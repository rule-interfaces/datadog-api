import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2

extension Datadog.Path.V2.Dashboard.Lists.DashboardList {
    public struct Dashboards: Sendable {
        package let contract: DatadogContracts.API
        package let dashboardListId: Int64
    }
}

extension Datadog.Path.V2.Dashboard.Lists.DashboardList {
    public var dashboards: Datadog.Path.V2.Dashboard.Lists.DashboardList.Dashboards { .init(contract: contract, dashboardListId: dashboardListId) }
}

extension Datadog.Path.V2.Dashboard.Lists.DashboardList.Dashboards {
    public func list() async throws(Datadog.Failure) -> Datadog.DashboardListItems { try await self.contract.v2.dashboard.lists.manual.dashboards.list(dashboardListId: self.dashboardListId) }

    public func create(dashboards: [Datadog.DashboardListItemRequest]? = nil) async throws(Datadog.Failure) -> Datadog.DashboardListAddItemsResponse {
        try await self.contract.v2.dashboard.lists.manual.dashboards.create(
            dashboardListId: self.dashboardListId,
            DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request.Create(dashboards: dashboards)
        )
    }

    public func update(dashboards: [Datadog.DashboardListItemRequest]? = nil) async throws(Datadog.Failure) -> Datadog.DashboardListUpdateItemsResponse {
        try await self.contract.v2.dashboard.lists.manual.dashboards.update(
            dashboardListId: self.dashboardListId,
            DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request.Update(dashboards: dashboards)
        )
    }

    public func delete(dashboards: [Datadog.DashboardListItemRequest]? = nil) async throws(Datadog.Failure) -> Datadog.DashboardListDeleteItemsResponse {
        try await self.contract.v2.dashboard.lists.manual.dashboards.delete(
            dashboardListId: self.dashboardListId,
            DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards.Request.Delete(dashboards: dashboards)
        )
    }
}
