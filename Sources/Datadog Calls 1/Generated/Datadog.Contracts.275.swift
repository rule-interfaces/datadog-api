public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Dora: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var dora: Datadog.Path.V2.Dora { .init(contract: contract) }
}
