public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryRuns {
    public struct Status: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryRuns {
    public var status: Datadog.Path.V2.LlmObs.V1.TopicDiscoveryRuns.Status { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryRuns.Status {
    public func get(configId: String) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsRunStatusResponse {
        try await self.contract.v2.llmObs.v1.topicDiscoveryRuns.status.get(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status.Request.GetQuery(configId: configId))
    }
}
