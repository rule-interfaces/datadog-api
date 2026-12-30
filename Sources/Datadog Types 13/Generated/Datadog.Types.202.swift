public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum NotificationChannelConfig: Hashable, Sendable, JSON.Coded {
        indirect case notificationChannelPhoneConfig(Datadog.NotificationChannelPhoneConfig)
        indirect case notificationChannelEmailConfig(Datadog.NotificationChannelEmailConfig)
        indirect case notificationChannelPushConfig(Datadog.NotificationChannelPushConfig)
        case other(JSON)
    }
}

extension Datadog.NotificationChannelConfig {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phone") { return .notificationChannelPhoneConfig(try Datadog.NotificationChannelPhoneConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("email") { return .notificationChannelEmailConfig(try Datadog.NotificationChannelEmailConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("push") { return .notificationChannelPushConfig(try Datadog.NotificationChannelPushConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .notificationChannelPhoneConfig(let value): try Datadog.NotificationChannelPhoneConfig.coder.json(value)
                case .notificationChannelEmailConfig(let value): try Datadog.NotificationChannelEmailConfig.coder.json(value)
                case .notificationChannelPushConfig(let value): try Datadog.NotificationChannelPushConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
