public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedServiceAccessTokenRelationships: Hashable, Sendable, JSON.Coded {
        public var ownedBy: Datadog.RelationshipToServiceAccount?

        public init(ownedBy: Datadog.RelationshipToServiceAccount? = nil) {
            self.ownedBy = ownedBy
        }
    }
}
