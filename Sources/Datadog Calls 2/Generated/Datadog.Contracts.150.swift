public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.NebiusCloud {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.NebiusCloud {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.NebiusCloud.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.NebiusCloud.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.NebiusCloudIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.nebiusCloud.accounts.list() }

    public func create(data: Datadog.NebiusCloudIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.NebiusCloudIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.nebiusCloud.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.NebiusCloud.Accounts.Request.Create(data: data))
    }
}
