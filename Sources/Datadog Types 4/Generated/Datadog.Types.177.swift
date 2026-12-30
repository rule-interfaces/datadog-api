public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeakedKeyAttributes: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var leakSource: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, leakSource: String? = nil) {
            self.date = date
            self.leakSource = leakSource
        }
    }
}
