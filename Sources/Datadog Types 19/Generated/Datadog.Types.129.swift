public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleRelationships: Hashable, Sendable, JSON.Coded {
        public var permissions: Datadog.RelationshipToPermissions?

        public init(permissions: Datadog.RelationshipToPermissions? = nil) {
            self.permissions = permissions
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingBatchResult: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamsOwnershipMappingBatchResultData?

        public init(data: Datadog.TeamsOwnershipMappingBatchResultData? = nil) {
            self.data = data
        }
    }
}
