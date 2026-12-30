public import Datadog_Types

extension Datadog.Path.V2.ErrorTracking {
    public struct Ingestion: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ErrorTracking {
    public var ingestion: Datadog.Path.V2.ErrorTracking.Ingestion { .init(contract: contract) }
}
