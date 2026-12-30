public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPagesComponentDataRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.StatusPagesComponentDataRelationshipsCreatedByUser?
        public var group: Datadog.StatusPagesComponentDataRelationshipsGroup?
        public var lastModifiedByUser: Datadog.StatusPagesComponentDataRelationshipsLastModifiedByUser?
        public var statusPage: Datadog.StatusPagesComponentDataRelationshipsStatusPage?

        public init(
            createdByUser: Datadog.StatusPagesComponentDataRelationshipsCreatedByUser? = nil,
            group: Datadog.StatusPagesComponentDataRelationshipsGroup? = nil,
            lastModifiedByUser: Datadog.StatusPagesComponentDataRelationshipsLastModifiedByUser? = nil,
            statusPage: Datadog.StatusPagesComponentDataRelationshipsStatusPage? = nil
        ) {
            self.createdByUser = createdByUser
            self.group = group
            self.lastModifiedByUser = lastModifiedByUser
            self.statusPage = statusPage
        }
    }
}
