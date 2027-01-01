public import Datadog_Types

extension Datadog.Path.V2.Events {
    public struct Config: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Events {
    public var config: Datadog.Path.V2.Events.Config { .init(contract: contract) }
}
