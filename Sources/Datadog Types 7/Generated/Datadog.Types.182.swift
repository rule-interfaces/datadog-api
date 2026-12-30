public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardInvitesDataObjectAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var hasSession: Bool?
        public var invitationExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sessionExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var shareToken: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: String? = nil,
            hasSession: Bool? = nil,
            invitationExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sessionExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shareToken: String? = nil
        ) {
            self.createdAt = createdAt
            self.email = email
            self.hasSession = hasSession
            self.invitationExpiry = invitationExpiry
            self.sessionExpiry = sessionExpiry
            self.shareToken = shareToken
        }
    }
}
