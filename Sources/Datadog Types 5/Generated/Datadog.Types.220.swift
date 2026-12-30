public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationChannelPushConfig: Hashable, Sendable, JSON.Coded {
        public var applicationName: String
        public var deviceName: String
        public let type: Datadog.NotificationChannelPushConfig.TypeValue

        public init(applicationName: String, deviceName: String) {
            self.applicationName = applicationName
            self.deviceName = deviceName
            self.type = .push
        }

        private init(applicationName: String, deviceName: String, type: Datadog.NotificationChannelPushConfig.TypeValue) {
            self.applicationName = applicationName
            self.deviceName = deviceName
            self.type = type
        }
    }
}

extension Datadog.NotificationChannelPushConfig.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotificationChannelPushConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case push
    }
}
