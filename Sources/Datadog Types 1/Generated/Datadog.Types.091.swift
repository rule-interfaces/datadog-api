public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppVersionAttributes: Hashable, Sendable, JSON.Coded {
        public var appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hasEverBeenPublished: Bool?
        public var name: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userId: Int64?
        public var userName: String?
        public var userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var version: Int64?

        public init(
            appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hasEverBeenPublished: Bool? = nil,
            name: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userId: Int64? = nil,
            userName: String? = nil,
            userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            version: Int64? = nil
        ) {
            self.appId = appId
            self.createdAt = createdAt
            self.hasEverBeenPublished = hasEverBeenPublished
            self.name = name
            self.updatedAt = updatedAt
            self.userId = userId
            self.userName = userName
            self.userUuid = userUuid
            self.version = version
        }
    }
}
