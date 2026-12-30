public import Datadog_Calls_1
public import Datadog_Calls_3

extension Datadog.Path.V2.Rum {
    public struct Query: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum {
    public var query: Datadog.Path.V2.Rum.Query { .init(contract: contract) }
}
