public import Datadog_Calls_1

extension Datadog.Path.V1.SecurityAnalytics {
    public struct Signals: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.SecurityAnalytics {
    public var signals: Datadog.Path.V1.SecurityAnalytics.Signals { .init(contract: contract) }
}
