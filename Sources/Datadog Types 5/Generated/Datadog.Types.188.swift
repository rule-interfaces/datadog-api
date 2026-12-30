public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionDataJobsMonitorOptions: Hashable, Sendable, JSON.Coded {
        public var alertOnEveryFailure: Bool?

        public init(alertOnEveryFailure: Bool? = nil) {
            self.alertOnEveryFailure = alertOnEveryFailure
        }
    }
}
