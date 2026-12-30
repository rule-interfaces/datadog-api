public import Datadog_Calls_1

extension Datadog.Path.V2.Usage {
    public struct Summary: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var summary: Datadog.Path.V2.Usage.Summary { .init(contract: contract) }
}
