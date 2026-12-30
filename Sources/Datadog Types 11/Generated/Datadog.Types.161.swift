public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalOrgAttributes: Hashable, Sendable, JSON.Coded {
        public var org: Datadog.GlobalOrg
        public var sourceRegion: String
        public var user: Datadog.GlobalOrgUser
        public var redirectUrl: String?

        public init(org: Datadog.GlobalOrg, sourceRegion: String, user: Datadog.GlobalOrgUser, redirectUrl: String? = nil) {
            self.org = org
            self.sourceRegion = sourceRegion
            self.user = user
            self.redirectUrl = redirectUrl
        }
    }
}
