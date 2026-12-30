import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Ci.Github {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci.Github {
    public var accounts: Datadog.Path.V2.Ci.Github.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci.Github.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.CIAppGitHubAccountsResponse { try await self.contract.v2.ci.github.accounts.list() }

    public func update(data: Datadog.CIAppGitHubAccountUpdateRequestData) async throws(Datadog.Failure) -> Datadog.CIAppGitHubAccountResponse {
        try await self.contract.v2.ci.github.accounts.update(DatadogContracts5.V2.Ci.Github.Accounts.Request.Update(data: data))
    }
}
