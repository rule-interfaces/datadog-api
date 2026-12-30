public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedFieldRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.RelationshipToUser
        public var incidentType: Datadog.RelationshipToIncidentType
        public var lastModifiedByUser: Datadog.RelationshipToUser

        public init(createdByUser: Datadog.RelationshipToUser, incidentType: Datadog.RelationshipToIncidentType, lastModifiedByUser: Datadog.RelationshipToUser) {
            self.createdByUser = createdByUser
            self.incidentType = incidentType
            self.lastModifiedByUser = lastModifiedByUser
        }
    }
}
