import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallNotificationRuleChannelRelationshipData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.OnCallNotificationRuleChannelRelationshipData.TypeValue.notificationChannels)
        public let type: Datadog.OnCallNotificationRuleChannelRelationshipData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .notificationChannels
        }

        private init(type: Datadog.OnCallNotificationRuleChannelRelationshipData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.OnCallNotificationRuleChannelRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OnCallNotificationRuleChannelRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationChannels = "notification_channels"
    }
}
