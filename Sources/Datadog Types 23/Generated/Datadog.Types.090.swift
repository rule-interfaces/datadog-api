public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConnectionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgConnection

        public init(data: Datadog.OrgConnection) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupMembershipListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OrgGroupMembershipData]
        public var links: Datadog.OrgGroupPaginationLinks?
        public var meta: Datadog.OrgGroupPaginationMeta?

        public init(data: [Datadog.OrgGroupMembershipData], links: Datadog.OrgGroupPaginationLinks? = nil, meta: Datadog.OrgGroupPaginationMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
