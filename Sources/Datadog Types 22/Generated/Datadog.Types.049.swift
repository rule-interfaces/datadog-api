import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingBatchResponse: Hashable, Sendable, JSON.Coded {
        @Named("atomic:results")
        public var atomicResults: [Datadog.TeamsOwnershipMappingBatchResult]?
        public var errors: [Datadog.TeamsOwnershipMappingBatchError]?

        public init(atomicResults: [Datadog.TeamsOwnershipMappingBatchResult]? = nil, errors: [Datadog.TeamsOwnershipMappingBatchError]? = nil) {
            self.atomicResults = atomicResults
            self.errors = errors
        }
    }
}
