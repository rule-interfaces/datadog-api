public import Datadog_Types

extension Datadog.Path.V2.Dashboards {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let dashboardId: String
    }
}

extension Datadog.Path.V2.Dashboards {
    public func callAsFunction(_ dashboardId: String) -> Datadog.Path.V2.Dashboards.Item { .init(contract: contract, dashboardId: dashboardId) }
}
