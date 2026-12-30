public import Datadog_Types

extension Datadog.Path.Unstable.Fleet {
    public struct Agent: Sendable {
        package let contract: DatadogContracts.API
        package let agentKey: String
    }
}

extension Datadog.Path.Unstable.Fleet {
    public func agent(_ agentKey: String) -> Datadog.Path.Unstable.Fleet.Agent { .init(contract: contract, agentKey: agentKey) }
}
