public import Datadog_Calls_1

extension Datadog.Path.V2.Network {
    public struct Dns: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Network {
    public var dns: Datadog.Path.V2.Network.Dns { .init(contract: contract) }
}
