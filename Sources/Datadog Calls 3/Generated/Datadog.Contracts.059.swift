public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs {
    public struct V3: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs {
    public var v3: Datadog.Path.V2.LlmObs.V3 { .init(contract: contract) }
}
