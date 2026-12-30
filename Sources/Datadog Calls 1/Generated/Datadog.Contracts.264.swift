public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Ddsql: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var ddsql: Datadog.Path.V2.Ddsql { .init(contract: contract) }
}
