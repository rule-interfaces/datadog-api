public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Slo: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var slo: Datadog.Path.V2.Slo { .init(contract: contract) }
}
