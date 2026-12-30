public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsRunSummary: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var status: String
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var configSnapshot: Datadog.LLMObsPatternsConfigSnapshot?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: String,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            configSnapshot: Datadog.LLMObsPatternsConfigSnapshot? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.status = status
            self.completedAt = completedAt
            self.configSnapshot = configSnapshot
        }
    }
}
