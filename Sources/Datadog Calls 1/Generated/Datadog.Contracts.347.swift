public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Fleet: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var fleet: Datadog.Path.V2.Fleet { .init(contract: contract) }
}
