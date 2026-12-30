import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Dashboards.Item {
    public struct Usage: Sendable {
        package let contract: DatadogContracts.API
        package let dashboardId: String
    }
}

extension Datadog.Path.V2.Dashboards.Item {
    public var usage: Datadog.Path.V2.Dashboards.Item.Usage { .init(contract: contract, dashboardId: dashboardId) }
}

extension Datadog.Path.V2.Dashboards.Item.Usage {
    public func get() async throws(Datadog.Failure) -> Datadog.DashboardUsageResponse { try await self.contract.v2.dashboards.usage.get(dashboardId: self.dashboardId) }
}
