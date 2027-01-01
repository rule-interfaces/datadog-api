public import Datadog_Calls_1
import Datadog_Contracts_6
public import Datadog_Types_17

extension Datadog.Path.V2.Integration {
    public struct Jira: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var jira: Datadog.Path.V2.Integration.Jira { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Jira {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Jira {
    public var accounts: Datadog.Path.V2.Integration.Jira.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Jira.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.JiraAccountsResponse { try await self.contract.v2.integration.jira.accounts.list() }
}
