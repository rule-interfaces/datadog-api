public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct IncidentCreateRelationships: Hashable, Sendable, JSON.Coded {
        public var commanderUser: Datadog.NullableRelationshipToUser?

        public init(commanderUser: Datadog.NullableRelationshipToUser? = nil) {
            self.commanderUser = commanderUser
        }
    }
}
