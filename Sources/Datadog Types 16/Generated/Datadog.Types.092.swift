public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardListListResponse: Hashable, Sendable, JSON.Coded {
        public var dashboardLists: [Datadog.DashboardList]?

        public init(dashboardLists: [Datadog.DashboardList]? = nil) {
            self.dashboardLists = dashboardLists
        }
    }
}
