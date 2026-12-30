public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationTemplateResponseData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentNotificationTemplateResponseData.TypeValue
        public var attributes: Datadog.IncidentNotificationTemplateAttributes?
        public var relationships: Datadog.IncidentNotificationTemplateRelationships?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            attributes: Datadog.IncidentNotificationTemplateAttributes? = nil,
            relationships: Datadog.IncidentNotificationTemplateRelationships? = nil
        ) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .notificationTemplates
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentNotificationTemplateResponseData.TypeValue,
            attributes: Datadog.IncidentNotificationTemplateAttributes?,
            relationships: Datadog.IncidentNotificationTemplateRelationships?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentNotificationTemplateResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentNotificationTemplateResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationTemplates = "notification_templates"
    }
}
