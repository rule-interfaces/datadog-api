public import Datadog_Calls_1
import Datadog_Contracts_2
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.IntegrationStep {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
        package let integration: String
    }
}

extension Datadog.Path.V2.IntegrationStep {
    public var accounts: Datadog.Path.V2.IntegrationStep.Accounts { .init(contract: contract, integration: integration) }
}

extension Datadog.Path.V2.IntegrationStep.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.CloudIntegrationAccountsResponse { try await self.contract.v2.cloudIntegration.accounts.list(integration: self.integration) }

    public func create(data: Datadog.CloudIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.CloudIntegrationAccountResponse {
        try await self.contract.v2.cloudIntegration.accounts.create(integration: self.integration, DatadogContracts2.V2.CloudIntegration.Accounts.Request.Create(data: data))
    }
}
