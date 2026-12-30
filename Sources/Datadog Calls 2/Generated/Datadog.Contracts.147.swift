public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_17
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.GithubCosts {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.GithubCosts {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.GithubCosts.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.GithubCosts.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.GitHubCostsIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.githubCosts.accounts.list() }

    public func create(data: Datadog.GitHubCostsIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.GitHubCostsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.githubCosts.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.Request.Create(data: data))
    }
}
