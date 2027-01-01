public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct SecurityEntities: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var securityEntities: Datadog.Path.V2.SecurityEntities { .init(contract: contract) }
}
