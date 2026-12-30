public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Test: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var test: Datadog.Path.V2.Test { .init(contract: contract) }
}
