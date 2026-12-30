public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationRuleResponseData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentNotificationRuleResponseData.TypeValue
        public var attributes: Datadog.IncidentNotificationRuleAttributes?
        public var relationships: Datadog.IncidentNotificationRuleRelationships?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.IncidentNotificationRuleAttributes? = nil, relationships: Datadog.IncidentNotificationRuleRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidentNotificationRules
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentNotificationRuleResponseData.TypeValue,
            attributes: Datadog.IncidentNotificationRuleAttributes?,
            relationships: Datadog.IncidentNotificationRuleRelationships?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentNotificationRuleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentNotificationRuleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentNotificationRules = "incident_notification_rules"
    }
}
