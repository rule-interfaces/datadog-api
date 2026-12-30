public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Spans: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var spans: Datadog.Path.V2.Spans { .init(contract: contract) }
}
