public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_4

extension Datadog.Path.V2.LlmObs.V1.IntegrationAccount {
    public struct Models: Sendable {
        package let contract: DatadogContracts.API
        package let integration: String
        package let accountId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.IntegrationAccount {
    public var models: Datadog.Path.V2.LlmObs.V1.IntegrationAccount.Models { .init(contract: contract, integration: integration, accountId: accountId) }
}

extension Datadog.Path.V2.LlmObs.V1.IntegrationAccount.Models {
    public func list() async throws(Datadog.Failure) -> [Datadog.LLMObsIntegrationModel] {
        try await self.contract.v2.llmObs.v1.integrations.models.list(integration: self.integration, accountId: self.accountId)
    }
}
