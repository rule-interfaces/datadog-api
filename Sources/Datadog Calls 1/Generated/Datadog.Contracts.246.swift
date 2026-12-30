import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_23

extension Datadog.Path.V2.Dashboard.Item {
    public struct Shared: Sendable {
        package let contract: DatadogContracts.API
        package let dashboardId: String
    }
}

extension Datadog.Path.V2.Dashboard.Item {
    public var shared: Datadog.Path.V2.Dashboard.Item.Shared { .init(contract: contract, dashboardId: dashboardId) }
}

extension Datadog.Path.V2.Dashboard.Item.Shared {
    public func list() async throws(Datadog.Failure) -> Datadog.ListSharedDashboardsResponse { try await self.contract.v2.dashboard.shared.list(dashboardId: self.dashboardId) }
}
