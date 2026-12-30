import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseMonitoringTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("databaseMonitoringTrigger")
        public var databaseMonitoringTrigger: JSON
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(databaseMonitoringTrigger: JSON, startStepNames: [String]? = nil) {
            self.databaseMonitoringTrigger = databaseMonitoringTrigger
            self.startStepNames = startStepNames
        }
    }
}
