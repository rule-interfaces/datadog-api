public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNotificationChannelData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateNotificationChannelData.TypeValue
        public var attributes: Datadog.CreateNotificationChannelAttributes?

        public init(attributes: Datadog.CreateNotificationChannelAttributes? = nil) {
            self.attributes = attributes
            self.type = .notificationChannels
        }

        private init(type: Datadog.CreateNotificationChannelData.TypeValue, attributes: Datadog.CreateNotificationChannelAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreateNotificationChannelData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateNotificationChannelData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationChannels = "notification_channels"
    }
}
