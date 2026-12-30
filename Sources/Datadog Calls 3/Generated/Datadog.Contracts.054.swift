public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.LlmObs.V1 {
    public struct TopicDiscoveryConfig: Sendable {
        package let contract: DatadogContracts.API
        package let configId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public func topicDiscoveryConfig(_ configId: String) -> Datadog.Path.V2.LlmObs.V1.TopicDiscoveryConfig { .init(contract: contract, configId: configId) }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryConfig {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.llmObs.v1.topicDiscoveryConfigs.delete(configId: self.configId) }
}
