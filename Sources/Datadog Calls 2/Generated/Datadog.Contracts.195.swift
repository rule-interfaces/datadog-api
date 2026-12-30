public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_17
public import Datadog_Types_20

extension Datadog.Path.V2.Integration.Gcp {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.Integration.Gcp {
    public func account(_ accountId: String) -> Datadog.Path.V2.Integration.Gcp.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.Integration.Gcp.Account {
    public func update(data: Datadog.GCPSTSServiceAccountUpdateRequestData? = nil) async throws(Datadog.Failure) -> Datadog.GCPSTSServiceAccountResponse {
        try await self.contract.v2.integration.gcp.accounts.update(accountId: self.accountId, DatadogContracts12.V2.Integration.Gcp.Accounts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.gcp.accounts.delete(accountId: self.accountId) }
}
