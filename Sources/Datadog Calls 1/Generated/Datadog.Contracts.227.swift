public import Datadog_Types

extension Datadog.Path.V2.Dashboard.Lists {
    public struct DashboardList: Sendable {
        package let contract: DatadogContracts.API
        package let dashboardListId: Int64
    }
}

extension Datadog.Path.V2.Dashboard.Lists {
    public func dashboardList(_ dashboardListId: Int64) -> Datadog.Path.V2.Dashboard.Lists.DashboardList { .init(contract: contract, dashboardListId: dashboardListId) }
}
