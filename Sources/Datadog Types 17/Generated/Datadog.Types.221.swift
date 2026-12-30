public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTopicsWithClusteredPointsResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var configId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var previousRunId: String
        public var runId: String
        public var topics: [Datadog.LLMObsPatternsTopicWithClusteredPoints]
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var configSnapshot: Datadog.LLMObsPatternsConfigSnapshot?

        public init(
            configId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            previousRunId: String,
            runId: String,
            topics: [Datadog.LLMObsPatternsTopicWithClusteredPoints],
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            configSnapshot: Datadog.LLMObsPatternsConfigSnapshot? = nil
        ) {
            self.configId = configId
            self.createdAt = createdAt
            self.previousRunId = previousRunId
            self.runId = runId
            self.topics = topics
            self.completedAt = completedAt
            self.configSnapshot = configSnapshot
        }
    }
}
