public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationRuleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentNotificationRuleCreateAttributes
        public let type: Datadog.IncidentNotificationRuleCreateData.TypeValue
        public var relationships: Datadog.IncidentNotificationRuleCreateDataRelationships?

        public init(attributes: Datadog.IncidentNotificationRuleCreateAttributes, relationships: Datadog.IncidentNotificationRuleCreateDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidentNotificationRules
        }

        private init(
            attributes: Datadog.IncidentNotificationRuleCreateAttributes,
            type: Datadog.IncidentNotificationRuleCreateData.TypeValue,
            relationships: Datadog.IncidentNotificationRuleCreateDataRelationships?
        ) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentNotificationRuleCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentNotificationRuleCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentNotificationRules = "incident_notification_rules"
    }
}
