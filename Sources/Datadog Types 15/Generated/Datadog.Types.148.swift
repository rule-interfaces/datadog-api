public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyRelationships: Hashable, Sendable, JSON.Coded {
        public var createdBy: Datadog.NullableRelationshipToUser?
        public var modifiedBy: Datadog.NullableRelationshipToUser?

        public init(createdBy: Datadog.NullableRelationshipToUser? = nil, modifiedBy: Datadog.NullableRelationshipToUser? = nil) {
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
        }
    }
}
