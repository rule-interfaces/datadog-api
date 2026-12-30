public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppMeta: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orgId: Int64?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedSinceDeployment: Bool?
        public var userId: Int64?
        public var userName: String?
        public var userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var version: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orgId: Int64? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedSinceDeployment: Bool? = nil,
            userId: Int64? = nil,
            userName: String? = nil,
            userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            version: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.orgId = orgId
            self.updatedAt = updatedAt
            self.updatedSinceDeployment = updatedSinceDeployment
            self.userId = userId
            self.userName = userName
            self.userUuid = userUuid
            self.version = version
        }
    }
}
