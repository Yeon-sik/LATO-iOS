import Flutter
import HealthKit

/// Foreground, read-only access to sleep observations already on this iPhone.
final class AppleWatchSleep {
  private let store = HKHealthStore()
  private let pageSize = 400

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard HKHealthStore.isHealthDataAvailable(),
          let type = HKObjectType.categoryType(forIdentifier: .sleepAnalysis) else {
      result(FlutterError(code: "health_unavailable", message: nil, details: nil))
      return
    }
    switch call.method {
    case "authorize":
      store.requestAuthorization(toShare: [], read: [type]) { completed, _ in
        DispatchQueue.main.async {
          // Completion does not reveal whether the user granted read access.
          if completed { result(nil) }
          else { result(FlutterError(code: "health_authorization", message: nil, details: nil)) }
        }
      }
    case "readPage":
      guard let args = call.arguments as? [String: Any], let since = args["since"] as? NSNumber else {
        result(FlutterError(code: "invalid_arguments", message: nil, details: nil))
        return
      }
      var anchor: HKQueryAnchor?
      if let encoded = args["anchor"] as? String {
        guard let data = Data(base64Encoded: encoded),
              let decoded = try? NSKeyedUnarchiver.unarchivedObject(ofClass: HKQueryAnchor.self, from: data) else {
          result(FlutterError(code: "invalid_anchor", message: nil, details: nil))
          return
        }
        anchor = decoded
      }
      let start = Date(timeIntervalSince1970: since.doubleValue / 1000)
      let predicate = HKQuery.predicateForSamples(withStart: start, end: nil, options: [])
      let query = HKAnchoredObjectQuery(type: type, predicate: predicate, anchor: anchor, limit: pageSize) {
        _, samples, deletions, next, error in
        guard error == nil, let samples, let deletions else {
          let problem = error as NSError?
          let invalid = args["anchor"] is String && problem?.domain == HKErrorDomain
            && problem?.code == HKError.Code.errorInvalidArgument.rawValue
          DispatchQueue.main.async {
            result(FlutterError(code: invalid ? "invalid_anchor" : "health_read", message: nil, details: nil))
          }
          return
        }
        if samples.isEmpty && deletions.isEmpty {
          DispatchQueue.main.async { result(["samples": [], "deleted": [], "anchor": "", "hasEvents": false]) }
          return
        }
        guard let next,
              let data = try? NSKeyedArchiver.archivedData(withRootObject: next, requiringSecureCoding: true) else {
          DispatchQueue.main.async { result(FlutterError(code: "health_read", message: nil, details: nil)) }
          return
        }
        let rows = samples.compactMap { ($0 as? HKCategorySample).map(Self.encode) }
        let page: [String: Any] = [
          "samples": rows, "deleted": deletions.map { $0.uuid.uuidString.lowercased() },
          "anchor": data.base64EncodedString(), "hasEvents": true
        ]
        DispatchQueue.main.async { result(page) }
      }
      store.execute(query)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private static func encode(_ sample: HKCategorySample) -> [String: Any] {
    // Do not pass device names, serial identifiers or arbitrary HealthKit metadata.
    var row: [String: Any] = [
      "id": sample.uuid.uuidString.lowercased(), "value": sample.value,
      "start": Int64((sample.startDate.timeIntervalSince1970 * 1000).rounded()),
      "end": Int64((sample.endDate.timeIntervalSince1970 * 1000).rounded())
    ]
    row["product"] = sample.sourceRevision.productType
    row["sourceBundle"] = sample.sourceRevision.source.bundleIdentifier
    row["sourceVersion"] = sample.sourceRevision.version
    // Use only the sample's original time zone. The iPhone may have moved.
    if let name = sample.metadata?[HKMetadataKeyTimeZone] as? String,
       let zone = TimeZone(identifier: name) {
      row["timeZone"] = zone.identifier
      row["startOffsetMinutes"] = zone.secondsFromGMT(for: sample.startDate) / 60
      row["endOffsetMinutes"] = zone.secondsFromGMT(for: sample.endDate) / 60
    }
    row["manufacturer"] = sample.device?.manufacturer
    row["model"] = sample.device?.model
    row["hardware"] = sample.device?.hardwareVersion
    row["userEntered"] = (sample.metadata?[HKMetadataKeyWasUserEntered] as? NSNumber)?.boolValue
    return row
  }
}
