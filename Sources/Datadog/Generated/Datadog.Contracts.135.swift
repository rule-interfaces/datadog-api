public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Entity: Sendable {
        package let contract: DatadogContracts.API
        package let entity: String
    }
}

extension Datadog.Path.V2 {
    public func entity(_ entity: String) -> Datadog.Path.V2.Entity { .init(contract: contract, entity: entity) }
}
