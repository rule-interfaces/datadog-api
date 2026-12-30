public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsActivityProgress: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var status: String
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: String, status: String, startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.status = status
            self.startedAt = startedAt
        }
    }
}
