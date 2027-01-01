public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Dashboards: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var dashboards: Datadog.Path.V2.Dashboards { .init(contract: contract) }
}
