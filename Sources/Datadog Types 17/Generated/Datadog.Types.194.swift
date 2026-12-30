public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationRuleRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.RelationshipToUser?
        public var incidentType: Datadog.RelationshipToIncidentType?
        public var lastModifiedByUser: Datadog.RelationshipToUser?
        public var notificationTemplate: Datadog.RelationshipToIncidentNotificationTemplate?

        public init(
            createdByUser: Datadog.RelationshipToUser? = nil,
            incidentType: Datadog.RelationshipToIncidentType? = nil,
            lastModifiedByUser: Datadog.RelationshipToUser? = nil,
            notificationTemplate: Datadog.RelationshipToIncidentNotificationTemplate? = nil
        ) {
            self.createdByUser = createdByUser
            self.incidentType = incidentType
            self.lastModifiedByUser = lastModifiedByUser
            self.notificationTemplate = notificationTemplate
        }
    }
}
