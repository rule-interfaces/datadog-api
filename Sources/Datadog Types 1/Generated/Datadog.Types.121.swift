public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveBillingDimensionsAttributes: Hashable, Sendable, JSON.Coded {
        public var month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var values: [String]?

        public init(month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, values: [String]? = nil) {
            self.month = month
            self.values = values
        }
    }
}
