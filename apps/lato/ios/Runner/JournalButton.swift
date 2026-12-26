import Flutter
import UIKit

final class JournalButtonFactory: NSObject, FlutterPlatformViewFactory {
  private let messenger: FlutterBinaryMessenger

  init(messenger: FlutterBinaryMessenger) {
    self.messenger = messenger
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }

  func create(withFrame frame: CGRect, viewIdentifier id: Int64, arguments args: Any?) -> FlutterPlatformView {
    JournalButton(
      frame: frame,
      parameters: args as? [String: Any] ?? [:],
      channel: FlutterMethodChannel(name: "lato/journal_button/\(id)", binaryMessenger: messenger)
    )
  }
}

private final class JournalButton: NSObject, FlutterPlatformView {
  private let button = UIButton(type: .system)
  private let accessory = UIImageView()
  private let channel: FlutterMethodChannel

  init(frame: CGRect, parameters: [String: Any], channel: FlutterMethodChannel) {
    self.channel = channel
    super.init()
    button.frame = frame
    accessory.translatesAutoresizingMaskIntoConstraints = false
    accessory.isUserInteractionEnabled = false
    accessory.contentMode = .scaleAspectFit
    button.addSubview(accessory)
    NSLayoutConstraint.activate([
      accessory.trailingAnchor.constraint(equalTo: button.trailingAnchor, constant: -12),
      accessory.centerYAnchor.constraint(equalTo: button.centerYAnchor),
      accessory.widthAnchor.constraint(equalToConstant: 16),
    ])
    apply(parameters)
    button.addAction(UIAction { [weak self] _ in
      self?.channel.invokeMethod("pressed", arguments: nil)
    }, for: .primaryActionTriggered)
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "update", let parameters = call.arguments as? [String: Any] else {
        result(FlutterMethodNotImplemented)
        return
      }
      self?.apply(parameters)
      result(nil)
    }
  }

  deinit {
    channel.setMethodCallHandler(nil)
  }

  private func apply(_ parameters: [String: Any]) {
    let title = parameters["label"] as? String ?? ""
    let subtitle = parameters["subtitle"] as? String
    let iconOnly = parameters["iconOnly"] as? Bool ?? false
    let selected = parameters["selected"] as? Bool ?? false
    let destructive = parameters["destructive"] as? Bool ?? false
    let kind = parameters["kind"] as? String
    let prominent = !destructive && (kind == "primary" || kind == "bedtime" || selected)
    let emphasized = parameters["emphasized"] as? Bool ?? false
    func color(_ key: String) -> UIColor? {
      guard let value = parameters[key] as? NSNumber else { return nil }
      let argb = value.uint32Value
      return UIColor(
        red: CGFloat((argb >> 16) & 255) / 255,
        green: CGFloat((argb >> 8) & 255) / 255,
        blue: CGFloat(argb & 255) / 255,
        alpha: 1
      )
    }
    let tint = color("tint") ?? .systemPurple

    var configuration: UIButton.Configuration
    if #available(iOS 26.0, *) {
      configuration = prominent ? .prominentGlass() : .glass()
    } else {
      configuration = prominent ? .filled() : .tinted()
    }
    configuration.titleLineBreakMode = .byWordWrapping
    configuration.subtitleLineBreakMode = .byWordWrapping
    configuration.subtitle = subtitle
    let symbol = parameters["symbol"] as? String
    let image = symbol.flatMap { UIImage(systemName: $0) }
    let disclosure = !iconOnly && image != nil && (symbol == "chevron.up" || symbol == "chevron.down")
    accessory.isHidden = !disclosure
    accessory.image = disclosure ? image : nil
    if iconOnly {
      // Symbols vary across supported iOS versions. Keep a visible control
      // and the full VoiceOver label even if the requested image is absent.
      let fallback: String
      switch symbol ?? "" {
      case "calendar.badge.clock": fallback = "calendar"
      case "bell.badge": fallback = "bell"
      case "applewatch": fallback = "clock"
      default: fallback = "ellipsis"
      }
      configuration.image = image ?? UIImage(systemName: fallback)
      if configuration.image == nil { configuration.title = "…" }
    } else {
      configuration.title = title
      if !disclosure { configuration.image = image }
    }
    configuration.imagePadding = 6
    configuration.cornerStyle = .capsule
    configuration.contentInsets = iconOnly
      ? .zero
      : NSDirectionalEdgeInsets(top: 7, leading: 12, bottom: 7, trailing: 12)
    let leading = subtitle != nil || disclosure
    if disclosure { configuration.contentInsets.trailing = 40 }
    if leading {
      configuration.titleAlignment = .leading
      configuration.imagePlacement = .trailing
    }
    configuration.showsActivityIndicator = parameters["busy"] as? Bool ?? false
    if emphasized {
      configuration.background.strokeColor = tint
      configuration.background.strokeWidth = 2
    }
    if let foreground = color("foreground") {
      configuration.baseForegroundColor = foreground
    } else if destructive || emphasized {
      configuration.baseForegroundColor = tint
    }
    button.contentHorizontalAlignment = leading ? .leading : .center
    button.tintColor = prominent || destructive || emphasized ? tint : .label
    button.configuration = configuration
    button.isEnabled = parameters["enabled"] as? Bool ?? true
    button.isSelected = selected
    let label = parameters["accessibilityLabel"] as? String
      ?? [title, subtitle].compactMap { $0 }.joined(separator: ", ")
    button.accessibilityLabel = emphasized ? label + ", 다음 기록" : label
    if selected {
      button.accessibilityTraits.insert(.selected)
    } else {
      button.accessibilityTraits.remove(.selected)
    }
    button.titleLabel?.adjustsFontForContentSizeCategory = true
  }

  func view() -> UIView { button }
}
