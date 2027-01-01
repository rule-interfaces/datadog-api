public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct LlmObs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var llmObs: Datadog.Path.V2.LlmObs { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs {
    public struct V1: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs {
    public var v1: Datadog.Path.V2.LlmObs.V1 { .init(contract: contract) }
}
