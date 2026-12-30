public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageDataRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.StatusPageDataRelationshipsCreatedByUser?
        public var lastModifiedByUser: Datadog.StatusPageDataRelationshipsLastModifiedByUser?

        public init(createdByUser: Datadog.StatusPageDataRelationshipsCreatedByUser? = nil, lastModifiedByUser: Datadog.StatusPageDataRelationshipsLastModifiedByUser? = nil) {
            self.createdByUser = createdByUser
            self.lastModifiedByUser = lastModifiedByUser
        }
    }
}
