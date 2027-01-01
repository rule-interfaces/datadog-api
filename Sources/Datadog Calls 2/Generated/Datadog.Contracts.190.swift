public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs.V2 {
    public struct Experiment: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: String
    }
}

extension Datadog.Path.V2.LlmObs.V2 {
    public func experiment(_ experimentId: String) -> Datadog.Path.V2.LlmObs.V2.Experiment { .init(contract: contract, experimentId: experimentId) }
}
