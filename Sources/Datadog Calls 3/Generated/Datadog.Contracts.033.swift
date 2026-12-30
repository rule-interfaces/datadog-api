public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21

extension Datadog.Path.V2.LlmObs.V1 {
    public struct TopicDiscoveryTemplates: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var topicDiscoveryTemplates: Datadog.Path.V2.LlmObs.V1.TopicDiscoveryTemplates { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.TopicDiscoveryTemplates {
    public func list() async throws(Datadog.Failure) -> Datadog.LLMObsPatternsTemplatesResponse { try await self.contract.v2.llmObs.v1.topicDiscoveryTemplates.list() }
}
