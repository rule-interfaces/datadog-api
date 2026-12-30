public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_20
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.ChatgptEnterprise {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.ChatgptEnterprise {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.ChatGPTEnterpriseIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.chatgptEnterprise.accounts.list() }

    public func create(data: Datadog.ChatGPTEnterpriseIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.ChatGPTEnterpriseIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.chatgptEnterprise.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.ChatgptEnterprise.Accounts.Request.Create(data: data))
    }
}
