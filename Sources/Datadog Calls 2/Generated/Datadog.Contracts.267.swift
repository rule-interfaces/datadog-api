public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Integrations.Okta {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integrations.Okta {
    public var accounts: Datadog.Path.V2.Integrations.Okta.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Integrations.Okta.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.OktaAccountsResponse { try await self.contract.v2.integrations.okta.accounts.list() }

    public func create(data: Datadog.OktaAccount) async throws(Datadog.Failure) -> Datadog.OktaAccountResponse {
        try await self.contract.v2.integrations.okta.accounts.create(DatadogContracts13.V2.Integrations.Okta.Accounts.Request.Create(data: data))
    }
}
