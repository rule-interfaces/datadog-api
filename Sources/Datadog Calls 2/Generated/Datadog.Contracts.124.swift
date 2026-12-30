public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct IntegrationInterfaces: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var integrationInterfaces: Datadog.Path.V2.IntegrationInterfaces { .init(contract: contract) }
}
