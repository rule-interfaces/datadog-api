public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLogGenerationSubscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SampleLogGenerationSubscriptionData

        public init(data: Datadog.SampleLogGenerationSubscriptionData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentGlobalKnowledgeResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentGlobalKnowledgeData

        public init(data: Datadog.SecurityAgentGlobalKnowledgeData) {
            self.data = data
        }
    }
}
