public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentHandleRelationshipsRequest: Hashable, Sendable, JSON.Coded {
        public var incidentType: Datadog.IncidentHandleRelationship
        public var commanderUser: Datadog.IncidentHandleRelationship?

        public init(incidentType: Datadog.IncidentHandleRelationship, commanderUser: Datadog.IncidentHandleRelationship? = nil) {
            self.incidentType = incidentType
            self.commanderUser = commanderUser
        }
    }
}
