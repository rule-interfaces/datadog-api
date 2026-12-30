public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct Jira: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var jira: Datadog.Path.V2.Integration.Jira { .init(contract: contract) }
}
