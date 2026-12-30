import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("monitorTrigger")
        public var monitorTrigger: Datadog.MonitorTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(monitorTrigger: Datadog.MonitorTrigger, startStepNames: [String]? = nil) {
            self.monitorTrigger = monitorTrigger
            self.startStepNames = startStepNames
        }
    }
}
