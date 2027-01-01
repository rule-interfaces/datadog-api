public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct GithubCosts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var githubCosts: Datadog.Path.V2.IntegrationInterfaces.GithubCosts { .init(contract: contract) }
}
