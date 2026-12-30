public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardListItems: Hashable, Sendable, JSON.Coded {
        public var dashboards: [Datadog.DashboardListItem]
        public var total: Int64?

        public init(dashboards: [Datadog.DashboardListItem], total: Int64? = nil) {
            self.dashboards = dashboards
            self.total = total
        }
    }
}
