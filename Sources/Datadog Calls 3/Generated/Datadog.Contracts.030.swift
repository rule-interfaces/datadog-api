public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_17

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryConfigs {
    public struct Latest: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryConfigs {
    public var latest: Datadog.Path.V2.LlmObs.V1.TopicDiscoveryConfigs.Latest { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryConfigs.Latest {
    public func get() async throws(Datadog.Failure) -> Datadog.LLMObsPatternsConfigResponse { try await self.contract.v2.llmObs.v1.topicDiscoveryConfigs.latest.get() }
}
