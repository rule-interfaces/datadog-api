public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentHandleRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.IncidentHandleRelationship
        public var incidentType: Datadog.IncidentHandleRelationship
        public var lastModifiedByUser: Datadog.IncidentHandleRelationship
        public var commanderUser: Datadog.IncidentHandleRelationship?

        public init(
            createdByUser: Datadog.IncidentHandleRelationship,
            incidentType: Datadog.IncidentHandleRelationship,
            lastModifiedByUser: Datadog.IncidentHandleRelationship,
            commanderUser: Datadog.IncidentHandleRelationship? = nil
        ) {
            self.createdByUser = createdByUser
            self.incidentType = incidentType
            self.lastModifiedByUser = lastModifiedByUser
            self.commanderUser = commanderUser
        }
    }
}
