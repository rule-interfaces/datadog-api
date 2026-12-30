public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalListRequestFilter: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var query: String?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, query: String? = nil, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.from = from
            self.query = query
            self.to = to
        }
    }
}
