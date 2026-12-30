public import Datadog_Types

extension Datadog.Path.Unstable {
    public struct Fleet: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.Unstable {
    public var fleet: Datadog.Path.Unstable.Fleet { .init(contract: contract) }
}

extension Datadog.Path.Unstable.Fleet {
    public struct Agents: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.Unstable.Fleet {
    public var agents: Datadog.Path.Unstable.Fleet.Agents { .init(contract: contract) }
}
