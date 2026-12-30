public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Widgets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var widgets: Datadog.Path.V2.Widgets { .init(contract: contract) }
}
