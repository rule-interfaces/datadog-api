public import Datadog_Types

extension Datadog.Path.V2.Dashboard {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let dashboardId: String
    }
}

extension Datadog.Path.V2.Dashboard {
    public func callAsFunction(_ dashboardId: String) -> Datadog.Path.V2.Dashboard.Item { .init(contract: contract, dashboardId: dashboardId) }
}
