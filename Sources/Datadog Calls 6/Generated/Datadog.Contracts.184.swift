public import Datadog_Calls_1

extension Datadog.Path.V1.Synthetics.Ci {
    public struct Batch: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics.Ci {
    public var batch: Datadog.Path.V1.Synthetics.Ci.Batch { .init(contract: contract) }
}
