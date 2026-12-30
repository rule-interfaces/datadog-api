public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_20
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.ChatgptEnterprise {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.ChatgptEnterprise {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.ChatgptEnterprise.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.ChatgptEnterprise.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.ChatGPTEnterpriseIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.chatgptEnterprise.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.ChatGPTEnterpriseIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.ChatGPTEnterpriseIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.chatgptEnterprise.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.chatgptEnterprise.accounts.delete(accountId: self.accountId) }
}
