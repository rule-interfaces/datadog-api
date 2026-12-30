public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs.V2 {
    public struct Experiments: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V2 {
    public var experiments: Datadog.Path.V2.LlmObs.V2.Experiments { .init(contract: contract) }
}
