public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamAttributes: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var name: String
        public var avatar: String?
        public var banner: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var handles: [String]?
        public var hiddenModules: [String]?
        public var isManaged: Bool?
        public var isOpenMembership: Bool?
        public var linkCount: Int32?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var provisionedBy: String?
        public var summary: String?
        public var userCount: Int32?
        public var visibleModules: [String]?

        public init(
            handle: String,
            name: String,
            avatar: String? = nil,
            banner: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            handles: [String]? = nil,
            hiddenModules: [String]? = nil,
            isManaged: Bool? = nil,
            isOpenMembership: Bool? = nil,
            linkCount: Int32? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            provisionedBy: String? = nil,
            summary: String? = nil,
            userCount: Int32? = nil,
            visibleModules: [String]? = nil
        ) {
            self.handle = handle
            self.name = name
            self.avatar = avatar
            self.banner = banner
            self.createdAt = createdAt
            self.description = description
            self.handles = handles
            self.hiddenModules = hiddenModules
            self.isManaged = isManaged
            self.isOpenMembership = isOpenMembership
            self.linkCount = linkCount
            self.modifiedAt = modifiedAt
            self.provisionedBy = provisionedBy
            self.summary = summary
            self.userCount = userCount
            self.visibleModules = visibleModules
        }
    }
}
