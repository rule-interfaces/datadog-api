public import Datadog_Calls_1

extension Datadog.Path.V2.Idp {
    public struct EntityIntegrations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Idp {
    public var entityIntegrations: Datadog.Path.V2.Idp.EntityIntegrations { .init(contract: contract) }
}
