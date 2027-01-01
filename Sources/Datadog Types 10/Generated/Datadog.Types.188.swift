public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum CreateNotificationChannelConfig: Hashable, Sendable, JSON.Coded {
        indirect case createPhoneNotificationChannelConfig(Datadog.CreatePhoneNotificationChannelConfig)
        indirect case createEmailNotificationChannelConfig(Datadog.CreateEmailNotificationChannelConfig)
        case other(JSON)
    }
}

extension Datadog.CreateNotificationChannelConfig {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("email") { return .createEmailNotificationChannelConfig(try Datadog.CreateEmailNotificationChannelConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("phone") { return .createPhoneNotificationChannelConfig(try Datadog.CreatePhoneNotificationChannelConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createPhoneNotificationChannelConfig(let value): try Datadog.CreatePhoneNotificationChannelConfig.coder.json(value)
                case .createEmailNotificationChannelConfig(let value): try Datadog.CreateEmailNotificationChannelConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
