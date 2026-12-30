public import Datadog_Calls_1

extension Datadog.Path.V1 {
    public struct Synthetics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var synthetics: Datadog.Path.V1.Synthetics { .init(contract: contract) }
}
