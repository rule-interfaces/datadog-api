public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Integrations.ConfluentCloud.Account {
    public struct Resource: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
        package let resourceId: String
    }
}

extension Datadog.Path.V2.Integrations.ConfluentCloud.Account {
    public func resource(_ resourceId: String) -> Datadog.Path.V2.Integrations.ConfluentCloud.Account.Resource { .init(contract: contract, accountId: accountId, resourceId: resourceId) }
}

extension Datadog.Path.V2.Integrations.ConfluentCloud.Account.Resource {
    public func get() async throws(Datadog.Failure) -> Datadog.ConfluentResourceResponse {
        try await self.contract.v2.integrations.confluentCloud.accounts.resources.get(accountId: self.accountId, resourceId: self.resourceId)
    }

    public func update(data: Datadog.ConfluentResourceRequestData) async throws(Datadog.Failure) -> Datadog.ConfluentResourceResponse {
        try await self.contract.v2.integrations.confluentCloud.accounts.resources.update(
            accountId: self.accountId,
            resourceId: self.resourceId,
            DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrations.confluentCloud.accounts.resources.delete(accountId: self.accountId, resourceId: self.resourceId) }
}
