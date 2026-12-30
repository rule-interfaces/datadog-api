public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedRoleRelationshipsResponse: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.RelationshipToUser?
        public var incidentType: Datadog.IncidentUserDefinedRoleIncidentTypeRelationship?
        public var lastModifiedByUser: Datadog.RelationshipToUser?

        public init(
            createdByUser: Datadog.RelationshipToUser? = nil,
            incidentType: Datadog.IncidentUserDefinedRoleIncidentTypeRelationship? = nil,
            lastModifiedByUser: Datadog.RelationshipToUser? = nil
        ) {
            self.createdByUser = createdByUser
            self.incidentType = incidentType
            self.lastModifiedByUser = lastModifiedByUser
        }
    }
}
