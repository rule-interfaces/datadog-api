public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Catalog: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var catalog: Datadog.Path.V2.Catalog { .init(contract: contract) }
}
