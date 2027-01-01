public import Datadog_Calls_1
import Datadog_Contracts_2
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.IntegrationStep {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let integration: String
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationStep {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationStep.Account { .init(contract: contract, integration: integration, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationStep.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.CloudIntegrationAccountResponse {
        try await self.contract.v2.cloudIntegration.accounts.get(integration: self.integration, accountId: self.accountId)
    }

    public func update(data: Datadog.CloudIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.CloudIntegrationAccountResponse {
        try await self.contract.v2.cloudIntegration.accounts.update(integration: self.integration, accountId: self.accountId, DatadogContracts2.V2.CloudIntegration.Accounts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.cloudIntegration.accounts.delete(integration: self.integration, accountId: self.accountId) }
}
