public import Datadog_Types

extension Datadog.Path.V2.Ci {
    public struct TestOptimization: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci {
    public var testOptimization: Datadog.Path.V2.Ci.TestOptimization { .init(contract: contract) }
}
