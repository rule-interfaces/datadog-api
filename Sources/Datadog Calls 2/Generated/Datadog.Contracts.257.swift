public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Integrations.ConfluentCloud {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integrations.ConfluentCloud {
    public var accounts: Datadog.Path.V2.Integrations.ConfluentCloud.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Integrations.ConfluentCloud.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.ConfluentAccountsResponse { try await self.contract.v2.integrations.confluentCloud.accounts.list() }

    public func create(data: Datadog.ConfluentAccountCreateRequestData) async throws(Datadog.Failure) -> Datadog.ConfluentAccountResponse {
        try await self.contract.v2.integrations.confluentCloud.accounts.create(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Request.Create(data: data))
    }
}
