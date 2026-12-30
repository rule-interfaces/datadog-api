public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_17
public import Datadog_Types_20

extension Datadog.Path.V2.Integration.Gcp {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Gcp {
    public var accounts: Datadog.Path.V2.Integration.Gcp.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Gcp.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.GCPSTSServiceAccountsResponse { try await self.contract.v2.integration.gcp.accounts.list() }

    public func create(data: Datadog.GCPSTSServiceAccountData? = nil) async throws(Datadog.Failure) -> Datadog.GCPSTSServiceAccountResponse {
        try await self.contract.v2.integration.gcp.accounts.create(DatadogContracts12.V2.Integration.Gcp.Accounts.Request.Create(data: data))
    }
}
