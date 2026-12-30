public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPagesComponentGroupRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.StatusPagesComponentGroupRelationshipsCreatedByUser?
        public var group: Datadog.StatusPagesComponentGroupRelationshipsGroup?
        public var lastModifiedByUser: Datadog.StatusPagesComponentGroupRelationshipsLastModifiedByUser?
        public var statusPage: Datadog.StatusPagesComponentGroupRelationshipsStatusPage?

        public init(
            createdByUser: Datadog.StatusPagesComponentGroupRelationshipsCreatedByUser? = nil,
            group: Datadog.StatusPagesComponentGroupRelationshipsGroup? = nil,
            lastModifiedByUser: Datadog.StatusPagesComponentGroupRelationshipsLastModifiedByUser? = nil,
            statusPage: Datadog.StatusPagesComponentGroupRelationshipsStatusPage? = nil
        ) {
            self.createdByUser = createdByUser
            self.group = group
            self.lastModifiedByUser = lastModifiedByUser
            self.statusPage = statusPage
        }
    }
}
