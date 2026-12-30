public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.IntegrationInterfaces.AzureOpenai {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.AzureOpenai {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.AzureOpenai.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.AzureOpenai.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.AzureOpenAIIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.azureOpenai.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.AzureOpenAIIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.AzureOpenAIIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.azureOpenai.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.azureOpenai.accounts.delete(accountId: self.accountId) }
}
