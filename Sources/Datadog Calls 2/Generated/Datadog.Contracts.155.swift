public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Integrations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var integrations: Datadog.Path.V2.LlmObs.V1.Integrations { .init(contract: contract) }
}
