public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeatUserDataAttributes: Hashable, Sendable, JSON.Coded {
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var name: String?

        public init(assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, email: String? = nil, name: String? = nil) {
            self.assignedAt = assignedAt
            self.email = email
            self.name = name
        }
    }
}
