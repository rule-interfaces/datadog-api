public import Datadog_Calls_1

extension Datadog.Path.V2.Network {
    public struct Connections: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Network {
    public var connections: Datadog.Path.V2.Network.Connections { .init(contract: contract) }
}
