public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12

extension Datadog.Path.V2.LlmObs.V1.Integration {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
        package let integration: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.Integration {
    public var accounts: Datadog.Path.V2.LlmObs.V1.Integration.Accounts { .init(contract: contract, integration: integration) }
}

extension Datadog.Path.V2.LlmObs.V1.Integration.Accounts {
    public func list() async throws(Datadog.Failure) -> [Datadog.LLMObsIntegrationAccount] { try await self.contract.v2.llmObs.v1.integrations.accounts.list(integration: self.integration) }
}
