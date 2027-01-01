public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Dem: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var dem: Datadog.Path.V2.Dem { .init(contract: contract) }
}
