public import Datadog_Types

extension Datadog.Path.V2.ErrorTracking {
    public struct Issues: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ErrorTracking {
    public var issues: Datadog.Path.V2.ErrorTracking.Issues { .init(contract: contract) }
}
