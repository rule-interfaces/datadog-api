public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyLinkTeamAttributes: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var name: String
        public var avatar: String?
        public var banner: Int64?
        public var isManaged: Bool?
        public var isOpenMembership: Bool?
        public var linkCount: Int64?
        public var summary: String?
        public var userCount: Int64?

        public init(
            handle: String,
            name: String,
            avatar: String? = nil,
            banner: Int64? = nil,
            isManaged: Bool? = nil,
            isOpenMembership: Bool? = nil,
            linkCount: Int64? = nil,
            summary: String? = nil,
            userCount: Int64? = nil
        ) {
            self.handle = handle
            self.name = name
            self.avatar = avatar
            self.banner = banner
            self.isManaged = isManaged
            self.isOpenMembership = isOpenMembership
            self.linkCount = linkCount
            self.summary = summary
            self.userCount = userCount
        }
    }
}
