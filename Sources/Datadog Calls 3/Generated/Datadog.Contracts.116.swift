public import Datadog_Calls_1

extension Datadog.Path.V2.Security {
    public struct Siem: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var siem: Datadog.Path.V2.Security.Siem { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Siem {
    public struct EntityRisks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Siem {
    public var entityRisks: Datadog.Path.V2.Security.Siem.EntityRisks { .init(contract: contract) }
}
