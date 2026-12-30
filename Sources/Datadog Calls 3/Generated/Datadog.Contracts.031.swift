public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_23

extension Datadog.Path.V2.LlmObs.V1 {
    public struct TopicDiscoveryRuns: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var topicDiscoveryRuns: Datadog.Path.V2.LlmObs.V1.TopicDiscoveryRuns { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryRuns {
    public func list(configId: String) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsRunsResponse {
        try await self.contract.v2.llmObs.v1.topicDiscoveryRuns.list(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Request.ListQuery(configId: configId))
    }

    public func create(data: Datadog.LLMObsPatternsTriggerRequestData) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsTriggerResponse {
        try await self.contract.v2.llmObs.v1.topicDiscoveryRuns.create(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Request.Create(data: data))
    }
}
