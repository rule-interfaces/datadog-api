public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTransitionFormRelationshipsRequest: Hashable, Sendable, JSON.Coded {
        public var incidentType: Datadog.IncidentTransitionFormIncidentTypeRelationship

        public init(incidentType: Datadog.IncidentTransitionFormIncidentTypeRelationship) {
            self.incidentType = incidentType
        }
    }
}
