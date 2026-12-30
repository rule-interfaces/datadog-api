public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.Integrations.Fastly.Account {
    public struct Service: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
        package let serviceId: String
    }
}

extension Datadog.Path.V2.Integrations.Fastly.Account {
    public func service(_ serviceId: String) -> Datadog.Path.V2.Integrations.Fastly.Account.Service { .init(contract: contract, accountId: accountId, serviceId: serviceId) }
}

extension Datadog.Path.V2.Integrations.Fastly.Account.Service {
    public func get() async throws(Datadog.Failure) -> Datadog.FastlyServiceResponse {
        try await self.contract.v2.integrations.fastly.accounts.services.get(accountId: self.accountId, serviceId: self.serviceId)
    }

    public func update(data: Datadog.FastlyServiceData) async throws(Datadog.Failure) -> Datadog.FastlyServiceResponse {
        try await self.contract.v2.integrations.fastly.accounts.services.update(
            accountId: self.accountId,
            serviceId: self.serviceId,
            DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrations.fastly.accounts.services.delete(accountId: self.accountId, serviceId: self.serviceId) }
}
