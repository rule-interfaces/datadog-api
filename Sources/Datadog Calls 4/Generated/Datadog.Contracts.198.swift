public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring {
    public struct SampleLogGeneration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var sampleLogGeneration: Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration { .init(contract: contract) }
}
