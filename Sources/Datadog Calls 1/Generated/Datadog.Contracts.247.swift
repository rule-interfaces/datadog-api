public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Ddsql: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var ddsql: Datadog.Path.V2.Ddsql { .init(contract: contract) }
}

extension Datadog.Path.V2.Ddsql {
    public struct Query: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ddsql {
    public var query: Datadog.Path.V2.Ddsql.Query { .init(contract: contract) }
}
