public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiUsageAndCosts {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiUsageAndCosts {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.OpenAIUsageAndCostsIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.openaiUsageAndCosts.accounts.list() }

    public func create(data: Datadog.OpenAIUsageAndCostsIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.OpenAIUsageAndCostsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.openaiUsageAndCosts.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Request.Create(data: data))
    }
}
