public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUpdateRelationships: Hashable, Sendable, JSON.Coded {
        public var commanderUser: Datadog.NullableRelationshipToUser?
        public var integrations: Datadog.RelationshipToIncidentIntegrationMetadatas?
        public var postmortem: Datadog.RelationshipToIncidentPostmortem?

        public init(
            commanderUser: Datadog.NullableRelationshipToUser? = nil,
            integrations: Datadog.RelationshipToIncidentIntegrationMetadatas? = nil,
            postmortem: Datadog.RelationshipToIncidentPostmortem? = nil
        ) {
            self.commanderUser = commanderUser
            self.integrations = integrations
            self.postmortem = postmortem
        }
    }
}
