public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_20
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.AnthropicUsageAndCosts {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.AnthropicUsageAndCosts {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.AnthropicUsageAndCostsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.anthropicUsageAndCosts.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.AnthropicUsageAndCostsIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.AnthropicUsageAndCostsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.anthropicUsageAndCosts.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.anthropicUsageAndCosts.accounts.delete(accountId: self.accountId) }
}
