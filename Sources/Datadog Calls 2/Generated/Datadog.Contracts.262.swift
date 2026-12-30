public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_17
public import Datadog_Types_20

extension Datadog.Path.V2.Integrations.Fastly {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integrations.Fastly {
    public var accounts: Datadog.Path.V2.Integrations.Fastly.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Integrations.Fastly.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.FastlyAccountsResponse { try await self.contract.v2.integrations.fastly.accounts.list() }

    public func create(data: Datadog.FastlyAccountCreateRequestData) async throws(Datadog.Failure) -> Datadog.FastlyAccountResponse {
        try await self.contract.v2.integrations.fastly.accounts.create(DatadogContracts13.V2.Integrations.Fastly.Accounts.Request.Create(data: data))
    }
}
