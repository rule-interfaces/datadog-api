public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardListDeleteItemsResponse: Hashable, Sendable, JSON.Coded {
        public var deletedDashboardsFromList: [Datadog.DashboardListItemResponse]?

        public init(deletedDashboardsFromList: [Datadog.DashboardListItemResponse]? = nil) {
            self.deletedDashboardsFromList = deletedDashboardsFromList
        }
    }
}
