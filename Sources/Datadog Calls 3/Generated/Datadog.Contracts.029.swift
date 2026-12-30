public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_21

extension Datadog.Path.V2.LlmObs.V1 {
    public struct TopicDiscoveryConfigs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var topicDiscoveryConfigs: Datadog.Path.V2.LlmObs.V1.TopicDiscoveryConfigs { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryConfigs {
    public func list() async throws(Datadog.Failure) -> Datadog.LLMObsPatternsConfigsResponse { try await self.contract.v2.llmObs.v1.topicDiscoveryConfigs.list() }

    public func replace(data: Datadog.LLMObsPatternsConfigUpsertRequestData) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsConfigResponse {
        try await self.contract.v2.llmObs.v1.topicDiscoveryConfigs.replace(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Request.Replace(data: data))
    }
}
