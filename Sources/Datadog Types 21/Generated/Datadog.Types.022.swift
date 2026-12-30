public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationTemplateCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentNotificationTemplateCreateAttributes
        public let type: Datadog.IncidentNotificationTemplateCreateData.TypeValue
        public var relationships: Datadog.IncidentNotificationTemplateCreateDataRelationships?

        public init(attributes: Datadog.IncidentNotificationTemplateCreateAttributes, relationships: Datadog.IncidentNotificationTemplateCreateDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .notificationTemplates
        }

        private init(
            attributes: Datadog.IncidentNotificationTemplateCreateAttributes,
            type: Datadog.IncidentNotificationTemplateCreateData.TypeValue,
            relationships: Datadog.IncidentNotificationTemplateCreateDataRelationships?
        ) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentNotificationTemplateCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentNotificationTemplateCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationTemplates = "notification_templates"
    }
}
