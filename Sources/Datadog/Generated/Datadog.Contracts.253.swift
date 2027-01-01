public import Datadog_Calls_1

extension Datadog.Path.V1.Integration.Pagerduty {
    public struct Configuration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Pagerduty {
    public var configuration: Datadog.Path.V1.Integration.Pagerduty.Configuration { .init(contract: contract) }
}
