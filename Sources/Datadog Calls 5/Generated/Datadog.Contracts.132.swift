public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Trace: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var trace: Datadog.Path.V2.Trace { .init(contract: contract) }
}
