public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOnCallNotificationRuleRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.UpdateOnCallNotificationRuleRequestData.TypeValue
        public var attributes: Datadog.UpdateOnCallNotificationRuleRequestAttributes?
        public var id: String?
        public var relationships: Datadog.OnCallNotificationRuleRelationships?

        public init(attributes: Datadog.UpdateOnCallNotificationRuleRequestAttributes? = nil, id: String? = nil, relationships: Datadog.OnCallNotificationRuleRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .notificationRules
        }

        private init(
            type: Datadog.UpdateOnCallNotificationRuleRequestData.TypeValue,
            attributes: Datadog.UpdateOnCallNotificationRuleRequestAttributes?,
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

extension Datadog.UpdateOnCallNotificationRuleRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateOnCallNotificationRuleRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRules = "notification_rules"
    }
}
