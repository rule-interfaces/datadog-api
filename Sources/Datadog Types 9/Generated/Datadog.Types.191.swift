public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInvitationDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inviteType: String?
        public var uuid: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, inviteType: String? = nil, uuid: String? = nil) {
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.inviteType = inviteType
            self.uuid = uuid
        }
    }
}
