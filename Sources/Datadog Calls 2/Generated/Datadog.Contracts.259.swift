public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Integrations.ConfluentCloud.Account {
    public struct Resources: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.Integrations.ConfluentCloud.Account {
    public var resources: Datadog.Path.V2.Integrations.ConfluentCloud.Account.Resources { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.Integrations.ConfluentCloud.Account.Resources {
    public func list() async throws(Datadog.Failure) -> Datadog.ConfluentResourcesResponse {
        try await self.contract.v2.integrations.confluentCloud.accounts.resources.list(accountId: self.accountId)
    }

    public func create(data: Datadog.ConfluentResourceRequestData) async throws(Datadog.Failure) -> Datadog.ConfluentResourceResponse {
        try await self.contract.v2.integrations.confluentCloud.accounts.resources.create(
            accountId: self.accountId,
            DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Request.Create(data: data)
        )
    }
}
