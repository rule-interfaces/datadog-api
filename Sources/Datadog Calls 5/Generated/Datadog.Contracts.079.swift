public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics.ApiMultistep {
    public struct Subtests: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics.ApiMultistep {
    public var subtests: Datadog.Path.V2.Synthetics.ApiMultistep.Subtests { .init(contract: contract) }
}
