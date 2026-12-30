public import Datadog_Calls_1

extension Datadog.Path.V2.Security.Siem {
    public struct Entity: Sendable {
        package let contract: DatadogContracts.API
        package let entityId: String
    }
}

extension Datadog.Path.V2.Security.Siem {
    public func entity(_ entityId: String) -> Datadog.Path.V2.Security.Siem.Entity { .init(contract: contract, entityId: entityId) }
}
