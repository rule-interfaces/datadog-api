public import Datadog_Calls_1

extension Datadog.Path.V2.Security.Siem {
    public struct EntityRisks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Siem {
    public var entityRisks: Datadog.Path.V2.Security.Siem.EntityRisks { .init(contract: contract) }
}
