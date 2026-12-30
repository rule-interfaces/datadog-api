public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Dashboard: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var dashboard: Datadog.Path.V2.Dashboard { .init(contract: contract) }
}
