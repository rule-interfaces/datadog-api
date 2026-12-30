public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics {
    public struct ApiMultistep: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics {
    public var apiMultistep: Datadog.Path.V2.Synthetics.ApiMultistep { .init(contract: contract) }
}
