public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.IntegrationInterfaces.AzureOpenai {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.AzureOpenai {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.AzureOpenai.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.AzureOpenai.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.AzureOpenAIIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.azureOpenai.accounts.list() }

    public func create(data: Datadog.AzureOpenAIIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.AzureOpenAIIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.azureOpenai.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Request.Create(data: data))
    }
}
