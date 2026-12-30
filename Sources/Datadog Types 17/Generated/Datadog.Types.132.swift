public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImportRelationships: Hashable, Sendable, JSON.Coded {
        public var commanderUser: Datadog.NullableRelationshipToUser?
        public var declaredByUser: Datadog.NullableRelationshipToUser?

        public init(commanderUser: Datadog.NullableRelationshipToUser? = nil, declaredByUser: Datadog.NullableRelationshipToUser? = nil) {
            self.commanderUser = commanderUser
            self.declaredByUser = declaredByUser
        }
    }
}
