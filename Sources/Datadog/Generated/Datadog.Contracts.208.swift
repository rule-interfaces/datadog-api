public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_20

extension Datadog.Path.V2.WebIntegration {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let integrationName: String
        package let accountId: String
    }
}

extension Datadog.Path.V2.WebIntegration {
    public func account(_ accountId: String) -> Datadog.Path.V2.WebIntegration.Account { .init(contract: contract, integrationName: integrationName, accountId: accountId) }
}

extension Datadog.Path.V2.WebIntegration.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.WebIntegrationAccountResponse {
        try await self.contract.v2.webIntegrations.accounts.get(integrationName: self.integrationName, accountId: self.accountId)
    }

    public func update(data: Datadog.WebIntegrationAccountUpdateRequestData) async throws(Datadog.Failure) -> Datadog.WebIntegrationAccountResponse {
        try await self.contract.v2.webIntegrations.accounts.update(
            integrationName: self.integrationName,
            accountId: self.accountId,
            DatadogContracts13.V2.WebIntegrations.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.webIntegrations.accounts.delete(integrationName: self.integrationName, accountId: self.accountId) }
}
