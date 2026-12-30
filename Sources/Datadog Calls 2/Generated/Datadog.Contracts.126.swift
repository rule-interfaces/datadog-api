public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_20
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.AnthropicUsageAndCosts {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.AnthropicUsageAndCosts {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.AnthropicUsageAndCostsIntegrationAccountsResponse {
        try await self.contract.v2.integrationInterfaces.anthropicUsageAndCosts.accounts.list()
    }

    public func create(data: Datadog.AnthropicUsageAndCostsIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.AnthropicUsageAndCostsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.anthropicUsageAndCosts.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Request.Create(data: data))
    }
}
