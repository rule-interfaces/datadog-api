public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardSummary: Hashable, Sendable, JSON.Coded {
        public var dashboards: [Datadog.DashboardSummaryDefinition]?

        public init(dashboards: [Datadog.DashboardSummaryDefinition]? = nil) {
            self.dashboards = dashboards
        }
    }
}
