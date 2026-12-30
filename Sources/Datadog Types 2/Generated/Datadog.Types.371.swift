import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("dashboardTrigger")
        public var dashboardTrigger: JSON
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(dashboardTrigger: JSON, startStepNames: [String]? = nil) {
            self.dashboardTrigger = dashboardTrigger
            self.startStepNames = startStepNames
        }
    }
}
