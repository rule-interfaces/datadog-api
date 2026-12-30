public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedPersonalAccessTokenRelationships: Hashable, Sendable, JSON.Coded {
        public var ownedBy: Datadog.RelationshipToUser?

        public init(ownedBy: Datadog.RelationshipToUser? = nil) {
            self.ownedBy = ownedBy
        }
    }
}
