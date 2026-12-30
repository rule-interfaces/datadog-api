public import Datadog_Types

extension Datadog.Path.V2 {
    public struct ErrorTracking: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var errorTracking: Datadog.Path.V2.ErrorTracking { .init(contract: contract) }
}
