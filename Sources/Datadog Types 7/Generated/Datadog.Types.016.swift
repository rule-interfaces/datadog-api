public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardInviteesItems: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var accessExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(email: String, accessExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.email = email
            self.accessExpiration = accessExpiration
            self.createdAt = createdAt
        }
    }
}
