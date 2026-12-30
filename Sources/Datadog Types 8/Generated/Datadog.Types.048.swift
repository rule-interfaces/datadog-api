public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporaryGrantRequestCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var justification: String
        public var total: Int64
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(justification: String, total: Int64, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.justification = justification
            self.total = total
            self.expiresAt = expiresAt
        }
    }
}
