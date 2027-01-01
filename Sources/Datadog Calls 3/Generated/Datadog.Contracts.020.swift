public import Datadog_Calls_1
public import Datadog_Calls_2

extension Datadog.Path.V2.Rum {
    public struct Query: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum {
    public var query: Datadog.Path.V2.Rum.Query { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Query {
    public struct Insight: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Query {
    public var insight: Datadog.Path.V2.Rum.Query.Insight { .init(contract: contract) }
}
