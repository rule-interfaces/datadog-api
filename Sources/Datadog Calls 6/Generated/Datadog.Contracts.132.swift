public import Datadog_Calls_1

extension Datadog.Path.V1.Integration {
    public struct Pagerduty: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration {
    public var pagerduty: Datadog.Path.V1.Integration.Pagerduty { .init(contract: contract) }
}
