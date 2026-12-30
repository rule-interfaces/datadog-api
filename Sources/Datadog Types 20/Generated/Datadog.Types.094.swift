public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOnCallNotificationRuleRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateOnCallNotificationRuleRequestData.TypeValue
        public var attributes: Datadog.OnCallNotificationRuleRequestAttributes?
        public var relationships: Datadog.OnCallNotificationRuleRelationships?

        public init(attributes: Datadog.OnCallNotificationRuleRequestAttributes? = nil, relationships: Datadog.OnCallNotificationRuleRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .notificationRules
        }

        private init(
            type: Datadog.CreateOnCallNotificationRuleRequestData.TypeValue,
            attributes: Datadog.OnCallNotificationRuleRequestAttributes?,
            relationships: Datadog.OnCallNotificationRuleRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.CreateOnCallNotificationRuleRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateOnCallNotificationRuleRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRules = "notification_rules"
    }
}
