public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct SharedDashboardInvitee: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: String
        public var accessExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, email: String, accessExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.createdAt = createdAt
            self.email = email
            self.accessExpiration = accessExpiration
        }
    }
}
