public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Query: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var query: Datadog.Path.V2.Query { .init(contract: contract) }
}
