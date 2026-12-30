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
    public struct IncidentNotificationRuleUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentNotificationRuleCreateAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentNotificationRuleUpdateData.TypeValue
        public var relationships: Datadog.IncidentNotificationRuleCreateDataRelationships?

        public init(
            attributes: Datadog.IncidentNotificationRuleCreateAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationships: Datadog.IncidentNotificationRuleCreateDataRelationships? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentNotificationRules
        }

        private init(
            attributes: Datadog.IncidentNotificationRuleCreateAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentNotificationRuleUpdateData.TypeValue,
            relationships: Datadog.IncidentNotificationRuleCreateDataRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentNotificationRuleUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentNotificationRuleUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentNotificationRules = "incident_notification_rules"
    }
}
