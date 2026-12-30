public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationRuleCreateDataRelationships: Hashable, Sendable, JSON.Coded {
        public var incidentType: Datadog.RelationshipToIncidentType?
        public var notificationTemplate: Datadog.RelationshipToIncidentNotificationTemplate?

        public init(incidentType: Datadog.RelationshipToIncidentType? = nil, notificationTemplate: Datadog.RelationshipToIncidentNotificationTemplate? = nil) {
            self.incidentType = incidentType
            self.notificationTemplate = notificationTemplate
        }
    }
}
