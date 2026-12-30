public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardListAddItemsResponse: Hashable, Sendable, JSON.Coded {
        public var addedDashboardsToList: [Datadog.DashboardListItemResponse]?

        public init(addedDashboardsToList: [Datadog.DashboardListItemResponse]? = nil) {
            self.addedDashboardsToList = addedDashboardsToList
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardListUpdateItemsResponse: Hashable, Sendable, JSON.Coded {
        public var dashboards: [Datadog.DashboardListItemResponse]?

        public init(dashboards: [Datadog.DashboardListItemResponse]? = nil) {
            self.dashboards = dashboards
        }
    }
}
