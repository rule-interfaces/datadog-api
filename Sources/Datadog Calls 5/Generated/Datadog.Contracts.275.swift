public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Metric: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2 {
    public func metric(_ metricName: String) -> Datadog.Path.V2.Metric { .init(contract: contract, metricName: metricName) }
}
