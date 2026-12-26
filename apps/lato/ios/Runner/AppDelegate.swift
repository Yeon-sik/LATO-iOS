import Flutter
import UIKit
import UniformTypeIdentifiers

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate, UIDocumentPickerDelegate {
  private var exportResult: FlutterResult?
  private var pendingExport: URL?
  private var backupResult: FlutterResult?

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let registrar = engineBridge.applicationRegistrar
    let publicLinks = FlutterMethodChannel(name: "lato/public_links", binaryMessenger: registrar.messenger())
    publicLinks.setMethodCallHandler { call, result in
      guard call.method == "open" else { result(FlutterMethodNotImplemented); return }
      guard let address = call.arguments as? String, let url = URL(string: address),
            url.scheme == "https", let host = url.host, !host.isEmpty,
            url.user == nil, url.password == nil else { result(false); return }
      UIApplication.shared.open(url, options: [:]) { opened in result(opened) }
    }
    registrar.register(JournalButtonFactory(messenger: registrar.messenger()), withId: "lato/journal_button")
    let appearance = FlutterMethodChannel(name: "lato/appearance", binaryMessenger: registrar.messenger())
    appearance.setMethodCallHandler { call, result in
      guard call.method == "setMode" else {
        result(FlutterMethodNotImplemented)
        return
      }
      let style: UIUserInterfaceStyle
      switch call.arguments as? String {
      case "light": style = .light
      case "dark": style = .dark
      case "system": style = .unspecified
      default:
        result(FlutterError(code: "invalid_appearance", message: nil, details: nil))
        return
      }
      for case let scene as UIWindowScene in UIApplication.shared.connectedScenes {
        for window in scene.windows {
          window.overrideUserInterfaceStyle = style
        }
      }
      result(nil)
    }
    let sleepChannel = FlutterMethodChannel(name: "lato/apple_watch_sleep", binaryMessenger: registrar.messenger())
    sleepChannel.setMethodCallHandler(AppleWatchSleep().handle)
    let channel = FlutterMethodChannel(name: "lato/local_storage", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else { result(FlutterError(code: "unavailable", message: nil, details: nil)); return }
      do {
        switch call.method {
        case "journalDirectory":
          let directory = try self.journalDirectory()
          if self.exportResult == nil { try self.removeStagedExports(in: directory) }
          result(directory.path)
        case "clearExportStaging":
          guard self.exportResult == nil else {
            result(FlutterError(code: "export_in_progress", message: nil, details: nil))
            return
          }
          try self.removeStagedExports(in: self.journalDirectory())
          result(nil)
        case "saveExport":
          try self.presentExport(call.arguments, result: result)
        case "pickBackup":
          self.presentBackup(result: result)
        default:
          result(FlutterMethodNotImplemented)
        }
      } catch {
        result(FlutterError(code: "storage_unavailable", message: nil, details: nil))
      }
    }
  }

  private func protect(_ location: URL) throws {
    var url = location
    let files = FileManager.default
    try files.setAttributes([.protectionKey: FileProtectionType.complete], ofItemAtPath: url.path)
    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    try url.setResourceValues(values)
  }

  private func journalDirectory() throws -> URL {
    let files = FileManager.default
    let support = try files.url(for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true)
    let directory = support.appendingPathComponent("LatoJournal", isDirectory: true)
    try files.createDirectory(at: directory, withIntermediateDirectories: true, attributes: [.protectionKey: FileProtectionType.complete])
    try protect(directory)
    for file in try files.contentsOfDirectory(at: directory, includingPropertiesForKeys: nil) {
      try protect(file)
    }
    return directory
  }

  private func removeStagedExports(in directory: URL) throws {
    // This directory belongs exclusively to the document picker, including crash leftovers.
    let staging = directory.appendingPathComponent("ExportStaging", isDirectory: true)
    if FileManager.default.fileExists(atPath: staging.path) { try FileManager.default.removeItem(at: staging) }
  }

  private var filePresenter: UIViewController? {
    guard exportResult == nil, backupResult == nil,
          let scene = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene }).first(where: { $0.activationState == .foregroundActive }),
          var presenter = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController else { return nil }
    while let next = presenter.presentedViewController { presenter = next }
    return presenter
  }

  private func presentBackup(result: @escaping FlutterResult) {
    guard let presenter = filePresenter else {
      result(FlutterError(code: "backup_unavailable", message: nil, details: nil))
      return
    }
    let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.json], asCopy: false)
    picker.delegate = self
    picker.isModalInPresentation = true
    backupResult = result
    presenter.present(picker, animated: true)
  }

  private enum BackupRead {
    case success(Data), tooLarge, failed
  }

  private nonisolated static func readBackup(_ url: URL) -> BackupRead {
    guard url.startAccessingSecurityScopedResource() else { return .failed }
    defer { url.stopAccessingSecurityScopedResource() }
    var error: NSError?
    var result: BackupRead = .failed
    NSFileCoordinator(filePresenter: nil).coordinate(readingItemAt: url, options: [], error: &error) { file in
      do {
        let handle = try FileHandle(forReadingFrom: file)
        defer { try? handle.close() }
        var data = Data()
        while let part = try handle.read(upToCount: 32 * 1024), !part.isEmpty {
          guard data.count + part.count <= 10 * 1024 * 1024 else {
            result = .tooLarge
            return
          }
          data.append(part)
        }
        result = .success(data)
      } catch {
        result = .failed
      }
    }
    return error == nil ? result : .failed
  }

  private func presentExport(_ arguments: Any?, result: @escaping FlutterResult) throws {
    guard let presenter = filePresenter,
          let args = arguments as? [String: Any], let name = args["name"] as? String,
          ["Lato-records.csv","Lato-records.json","Lato-archive.json","Lato-usage.json"].contains(name),
          let bytes = args["bytes"] as? FlutterStandardTypedData else {
      result(FlutterError(code: "export_unavailable", message: nil, details: nil))
      return
    }
    let directory = try journalDirectory()
    try removeStagedExports(in: directory)
    let staging = directory.appendingPathComponent("ExportStaging", isDirectory: true)
    let file = staging.appendingPathComponent(name)
    do {
      try FileManager.default.createDirectory(at: staging, withIntermediateDirectories: true, attributes: [.protectionKey: FileProtectionType.complete])
      try protect(staging)
      try bytes.data.write(to: file, options: [.atomic, .completeFileProtection])
      try protect(file)
    } catch {
      try? removeStagedExports(in: directory)
      throw error
    }
    let picker = UIDocumentPickerViewController(forExporting: [file], asCopy: true)
    picker.delegate = self
    picker.isModalInPresentation = true
    pendingExport = staging
    exportResult = result
    presenter.present(picker, animated: true)
  }

  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    guard backupResult != nil else {
      finishExport(saved: !urls.isEmpty)
      return
    }
    guard let url = urls.first else {
      documentPickerWasCancelled(controller)
      return
    }
    DispatchQueue.global(qos: .userInitiated).async {
      let result = AppDelegate.readBackup(url)
      DispatchQueue.main.async {
        let completion = self.backupResult
        self.backupResult = nil
        switch result {
        case .success(let data):
          completion?(FlutterStandardTypedData(bytes: data))
        case .tooLarge:
          completion?(FlutterError(code: "backup_too_large", message: nil, details: nil))
        case .failed:
          completion?(FlutterError(code: "backup_read_failed", message: nil, details: nil))
        }
      }
    }
  }

  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    if let completion = backupResult {
      backupResult = nil
      completion(nil)
    } else {
      finishExport(saved: false)
    }
  }

  private func finishExport(saved: Bool) {
    let completion = exportResult
    exportResult = nil
    defer { pendingExport = nil }
    do {
      if let staging = pendingExport { try FileManager.default.removeItem(at: staging) }
      completion?(saved)
    } catch {
      completion?(FlutterError(code: saved ? "export_cleanup_after_save" : "export_cleanup_failed", message: nil, details: nil))
    }
  }
}
