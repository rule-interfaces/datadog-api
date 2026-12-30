public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.NebiusCloud {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.NebiusCloud {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.NebiusCloud.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.NebiusCloud.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.NebiusCloudIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.nebiusCloud.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.NebiusCloudIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.NebiusCloudIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.nebiusCloud.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.nebiusCloud.accounts.delete(accountId: self.accountId) }
}
