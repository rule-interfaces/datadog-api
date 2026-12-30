public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Evaluators: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var evaluators: Datadog.Path.V2.LlmObs.V1.Evaluators { .init(contract: contract) }
}
