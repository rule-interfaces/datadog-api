public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageAsIncludedRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.StatusPageAsIncludedRelationshipsCreatedByUser?
        public var lastModifiedByUser: Datadog.StatusPageAsIncludedRelationshipsLastModifiedByUser?

        public init(createdByUser: Datadog.StatusPageAsIncludedRelationshipsCreatedByUser? = nil, lastModifiedByUser: Datadog.StatusPageAsIncludedRelationshipsLastModifiedByUser? = nil) {
            self.createdByUser = createdByUser
            self.lastModifiedByUser = lastModifiedByUser
        }
    }
}
