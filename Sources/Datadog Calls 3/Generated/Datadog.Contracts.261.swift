public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct SiemHistoricalDetections: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var siemHistoricalDetections: Datadog.Path.V2.SiemHistoricalDetections { .init(contract: contract) }
}
