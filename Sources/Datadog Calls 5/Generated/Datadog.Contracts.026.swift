public import Datadog_Calls_1

extension Datadog.Path.V2.Spans {
    public struct Analytics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Spans {
    public var analytics: Datadog.Path.V2.Spans.Analytics { .init(contract: contract) }
}
