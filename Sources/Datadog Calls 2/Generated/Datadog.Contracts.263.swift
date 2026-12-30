public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_11
public import Datadog_Types_20

extension Datadog.Path.V2.Integrations.Fastly {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.Integrations.Fastly {
    public func account(_ accountId: String) -> Datadog.Path.V2.Integrations.Fastly.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.Integrations.Fastly.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.FastlyAccountResponse { try await self.contract.v2.integrations.fastly.accounts.get(accountId: self.accountId) }

    public func update(data: Datadog.FastlyAccountUpdateRequestData) async throws(Datadog.Failure) -> Datadog.FastlyAccountResponse {
        try await self.contract.v2.integrations.fastly.accounts.update(accountId: self.accountId, DatadogContracts13.V2.Integrations.Fastly.Accounts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrations.fastly.accounts.delete(accountId: self.accountId) }
}
