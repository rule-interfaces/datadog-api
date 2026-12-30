public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_13
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Integrations.Okta {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.Integrations.Okta {
    public func account(_ accountId: String) -> Datadog.Path.V2.Integrations.Okta.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.Integrations.Okta.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.OktaAccountResponse { try await self.contract.v2.integrations.okta.accounts.get(accountId: self.accountId) }

    public func update(data: Datadog.OktaAccountUpdateRequestData) async throws(Datadog.Failure) -> Datadog.OktaAccountResponse {
        try await self.contract.v2.integrations.okta.accounts.update(accountId: self.accountId, DatadogContracts13.V2.Integrations.Okta.Accounts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrations.okta.accounts.delete(accountId: self.accountId) }
}
