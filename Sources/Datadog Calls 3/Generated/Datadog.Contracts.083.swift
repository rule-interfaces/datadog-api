public import Datadog_Calls_1

extension Datadog.Path.V2.Security.Findings {
    public struct Automation: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings {
    public var automation: Datadog.Path.V2.Security.Findings.Automation { .init(contract: contract) }
}
