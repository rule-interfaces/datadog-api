public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Actions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var actions: Datadog.Path.V2.Actions { .init(contract: contract) }
}
