public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallNotificationRuleData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.OnCallNotificationRuleData.TypeValue
        public var attributes: Datadog.OnCallNotificationRuleAttributes?
        public var id: String?
        public var relationships: Datadog.OnCallNotificationRuleRelationships?

        public init(attributes: Datadog.OnCallNotificationRuleAttributes? = nil, id: String? = nil, relationships: Datadog.OnCallNotificationRuleRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .notificationRules
        }

        private init(
            type: Datadog.OnCallNotificationRuleData.TypeValue,
            attributes: Datadog.OnCallNotificationRuleAttributes?,
            id: String?,
            relationships: Datadog.OnCallNotificationRuleRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.OnCallNotificationRuleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OnCallNotificationRuleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRules = "notification_rules"
    }
}
