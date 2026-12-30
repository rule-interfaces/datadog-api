public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.IntegrationInterfaces.CoreweaveCloud {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.CoreweaveCloud {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.CoreweaveCloud.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.CoreweaveCloud.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.CoreWeaveCloudIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.coreweaveCloud.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.CoreWeaveCloudIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.CoreWeaveCloudIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.coreweaveCloud.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.coreweaveCloud.accounts.delete(accountId: self.accountId) }
}
