public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21

extension Datadog.Path.V2.LlmObs.V1 {
    public struct TopicDiscoveryTopics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var topicDiscoveryTopics: Datadog.Path.V2.LlmObs.V1.TopicDiscoveryTopics { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryTopics {
    public func list(configId: String, runId: String? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsTopicsResponse {
        try await self.contract.v2.llmObs.v1.topicDiscoveryTopics.list(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.Request.ListQuery(configId: configId, runId: runId))
    }
}
