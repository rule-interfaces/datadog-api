public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPhoneNotificationRuleSettings: Hashable, Sendable, JSON.Coded {
        public var method: Datadog.OnCallPhoneNotificationRuleSettings.Method
        public let type: Datadog.OnCallPhoneNotificationRuleSettings.TypeValue

        public init(method: Datadog.OnCallPhoneNotificationRuleSettings.Method) {
            self.method = method
            self.type = .phone
        }

        private init(method: Datadog.OnCallPhoneNotificationRuleSettings.Method, type: Datadog.OnCallPhoneNotificationRuleSettings.TypeValue) {
            self.method = method
            self.type = type
        }
    }
}

extension Datadog.OnCallPhoneNotificationRuleSettings.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sms": .sms
            case "voice": .voice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "sms"
        case .voice: "voice"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallPhoneNotificationRuleSettings.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OnCallPhoneNotificationRuleSettings {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case voice
        case other(String)
    }
}

extension Datadog.OnCallPhoneNotificationRuleSettings {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phone
    }
}
