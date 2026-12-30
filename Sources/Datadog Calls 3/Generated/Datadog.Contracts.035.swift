public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_23

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryTopics {
    public struct WithClusterPoints: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryTopics {
    public var withClusterPoints: Datadog.Path.V2.LlmObs.V1.TopicDiscoveryTopics.WithClusterPoints { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryTopics.WithClusterPoints {
    public func list(configId: String, runId: String? = nil, includeMetrics: Bool? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsTopicsWithClusteredPointsResponse {
        try await self.contract.v2.llmObs.v1.topicDiscoveryTopics.withClusterPoints.list(
            DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.WithClusterPoints.Request.ListQuery(configId: configId, runId: runId, includeMetrics: includeMetrics)
        )
    }
}
