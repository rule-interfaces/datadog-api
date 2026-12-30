public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OrgGroupData]
        public var links: Datadog.OrgGroupPaginationLinks?
        public var meta: Datadog.OrgGroupPaginationMeta?

        public init(data: [Datadog.OrgGroupData], links: Datadog.OrgGroupPaginationLinks? = nil, meta: Datadog.OrgGroupPaginationMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
