public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Experimentation: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var experimentation: Datadog.Path.V2.LlmObs.V1.Experimentation { .init(contract: contract) }
}
