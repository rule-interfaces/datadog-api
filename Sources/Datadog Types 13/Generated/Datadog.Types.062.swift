public import Datadog_Types_1
public import Datadog_Types_3
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConnectionListResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.OrgConnectionListResponseMetaPage?

        public init(page: Datadog.OrgConnectionListResponseMetaPage? = nil) {
            self.page = page
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupMembershipBulkUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var orgs: [Datadog.GlobalOrgIdentifier]

        public init(orgs: [Datadog.GlobalOrgIdentifier]) {
            self.orgs = orgs
        }
    }
}
