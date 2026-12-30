public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentGoogleChatConfigurationRelationshipsRequest: Hashable, Sendable, JSON.Coded {
        public var incidentType: Datadog.RelationshipToIncidentType

        public init(incidentType: Datadog.RelationshipToIncidentType) {
            self.incidentType = incidentType
        }
    }
}
