public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_10
public import Datadog_Types_20

extension Datadog.Path.V2.Integrations.ConfluentCloud {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.Integrations.ConfluentCloud {
    public func account(_ accountId: String) -> Datadog.Path.V2.Integrations.ConfluentCloud.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.Integrations.ConfluentCloud.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.ConfluentAccountResponse { try await self.contract.v2.integrations.confluentCloud.accounts.get(accountId: self.accountId) }

    public func update(data: Datadog.ConfluentAccountUpdateRequestData) async throws(Datadog.Failure) -> Datadog.ConfluentAccountResponse {
        try await self.contract.v2.integrations.confluentCloud.accounts.update(accountId: self.accountId, DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrations.confluentCloud.accounts.delete(accountId: self.accountId) }
}
