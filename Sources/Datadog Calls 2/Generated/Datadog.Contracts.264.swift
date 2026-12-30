public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.Integrations.Fastly.Account {
    public struct Services: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.Integrations.Fastly.Account {
    public var services: Datadog.Path.V2.Integrations.Fastly.Account.Services { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.Integrations.Fastly.Account.Services {
    public func list() async throws(Datadog.Failure) -> Datadog.FastlyServicesResponse { try await self.contract.v2.integrations.fastly.accounts.services.list(accountId: self.accountId) }

    public func create(data: Datadog.FastlyServiceData) async throws(Datadog.Failure) -> Datadog.FastlyServiceResponse {
        try await self.contract.v2.integrations.fastly.accounts.services.create(accountId: self.accountId, DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Request.Create(data: data))
    }
}
