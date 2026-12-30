public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Integration: Sendable {
        package let contract: DatadogContracts.API
        package let integration: String
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public func integration(_ integration: String) -> Datadog.Path.V2.LlmObs.V1.Integration { .init(contract: contract, integration: integration) }
}
