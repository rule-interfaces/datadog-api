public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccessTokenRelationships: Hashable, Sendable, JSON.Coded {
        public var leakInformation: Datadog.RelationshipToLeakedKey?
        public var ownedBy: Datadog.RelationshipToServiceAccount?

        public init(leakInformation: Datadog.RelationshipToLeakedKey? = nil, ownedBy: Datadog.RelationshipToServiceAccount? = nil) {
            self.leakInformation = leakInformation
            self.ownedBy = ownedBy
        }
    }
}
