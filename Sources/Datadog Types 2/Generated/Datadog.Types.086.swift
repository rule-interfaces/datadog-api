public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentMetadata: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userId: Int64?
        public var userName: String?
        public var userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, userId: Int64? = nil, userName: String? = nil, userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.createdAt = createdAt
            self.userId = userId
            self.userName = userName
            self.userUuid = userUuid
        }
    }
}
