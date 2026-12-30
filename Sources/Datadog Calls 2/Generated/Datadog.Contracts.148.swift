public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_17
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.GithubCosts {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.GithubCosts {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.GithubCosts.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.GithubCosts.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.GitHubCostsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.githubCosts.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.GitHubCostsIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.GitHubCostsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.githubCosts.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.GithubCosts.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.githubCosts.accounts.delete(accountId: self.accountId) }
}
