public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiUsageAndCosts {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiUsageAndCosts {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.OpenAIUsageAndCostsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.openaiUsageAndCosts.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.OpenAIUsageAndCostsIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.OpenAIUsageAndCostsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.openaiUsageAndCosts.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.openaiUsageAndCosts.accounts.delete(accountId: self.accountId) }
}
