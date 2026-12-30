public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsRunStatusResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var progress: [Datadog.LLMObsPatternsActivityProgress]
        public var status: String
        public var step: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, progress: [Datadog.LLMObsPatternsActivityProgress], status: String, step: String) {
            self.createdAt = createdAt
            self.progress = progress
            self.status = status
            self.step = step
        }
    }
}
