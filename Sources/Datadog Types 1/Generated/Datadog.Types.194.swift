public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthNMappingTeamAttributes: Hashable, Sendable, JSON.Coded {
        public var avatar: String?
        public var banner: Int64?
        public var handle: String?
        public var linkCount: Int32?
        public var name: String?
        public var summary: String?
        public var userCount: Int32?

        public init(avatar: String? = nil, banner: Int64? = nil, handle: String? = nil, linkCount: Int32? = nil, name: String? = nil, summary: String? = nil, userCount: Int32? = nil) {
            self.avatar = avatar
            self.banner = banner
            self.handle = handle
            self.linkCount = linkCount
            self.name = name
            self.summary = summary
            self.userCount = userCount
        }
    }
}
