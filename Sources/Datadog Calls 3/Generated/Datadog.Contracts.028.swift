public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21

extension Datadog.Path.V2.LlmObs.V1 {
    public struct TopicDiscoveryClusteredPoints: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var topicDiscoveryClusteredPoints: Datadog.Path.V2.LlmObs.V1.TopicDiscoveryClusteredPoints { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryClusteredPoints {
    public func list(topicId: String, pageSize: Int64? = nil, pageToken: String? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsClusteredPointsResponse {
        try await self.contract.v2.llmObs.v1.topicDiscoveryClusteredPoints.list(
            DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryClusteredPoints.Request.ListQuery(topicId: topicId, pageSize: pageSize, pageToken: pageToken)
        )
    }
}
