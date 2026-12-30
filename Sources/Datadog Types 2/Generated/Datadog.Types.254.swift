public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePhoneNotificationChannelConfig: Hashable, Sendable, JSON.Coded {
        public var number: String
        public let type: Datadog.CreatePhoneNotificationChannelConfig.TypeValue

        public init(number: String) {
            self.number = number
            self.type = .phone
        }

        private init(number: String, type: Datadog.CreatePhoneNotificationChannelConfig.TypeValue) {
            self.number = number
            self.type = type
        }
    }
}

extension Datadog.CreatePhoneNotificationChannelConfig.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreatePhoneNotificationChannelConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phone
    }
}
