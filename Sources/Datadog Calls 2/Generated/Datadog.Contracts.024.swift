public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct NebiusCloud: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var nebiusCloud: Datadog.Path.V2.IntegrationInterfaces.NebiusCloud { .init(contract: contract) }
}
