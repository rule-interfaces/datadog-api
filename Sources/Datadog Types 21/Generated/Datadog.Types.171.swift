public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationChannelData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.NotificationChannelData.TypeValue
        public var attributes: Datadog.NotificationChannelAttributes?
        public var id: String?

        public init(attributes: Datadog.NotificationChannelAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .notificationChannels
        }

        private init(type: Datadog.NotificationChannelData.TypeValue, attributes: Datadog.NotificationChannelAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.NotificationChannelData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotificationChannelData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationChannels = "notification_channels"
    }
}
