public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.IntegrationInterfaces.CoreweaveCloud {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.CoreweaveCloud {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.CoreweaveCloud.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.CoreweaveCloud.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.CoreWeaveCloudIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.coreweaveCloud.accounts.list() }

    public func create(data: Datadog.CoreWeaveCloudIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.CoreWeaveCloudIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.coreweaveCloud.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.CoreweaveCloud.Accounts.Request.Create(data: data))
    }
}
