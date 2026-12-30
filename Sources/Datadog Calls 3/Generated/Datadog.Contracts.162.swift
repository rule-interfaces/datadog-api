public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Network: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var network: Datadog.Path.V2.Network { .init(contract: contract) }
}
