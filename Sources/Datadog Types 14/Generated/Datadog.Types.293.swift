import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("scheduleTrigger")
        public var scheduleTrigger: Datadog.ScheduleTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(scheduleTrigger: Datadog.ScheduleTrigger, startStepNames: [String]? = nil) {
            self.scheduleTrigger = scheduleTrigger
            self.startStepNames = startStepNames
        }
    }
}
