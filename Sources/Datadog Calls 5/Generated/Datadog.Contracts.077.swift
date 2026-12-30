public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Synthetics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var synthetics: Datadog.Path.V2.Synthetics { .init(contract: contract) }
}
