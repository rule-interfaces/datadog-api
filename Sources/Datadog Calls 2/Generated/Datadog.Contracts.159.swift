public import Datadog_Calls_1

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Spans: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var spans: Datadog.Path.V2.LlmObs.V1.Spans { .init(contract: contract) }
}
