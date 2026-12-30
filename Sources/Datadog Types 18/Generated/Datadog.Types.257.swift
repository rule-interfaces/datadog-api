import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallShiftChangeTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("onCallShiftChangeTrigger")
        public var onCallShiftChangeTrigger: Datadog.OnCallShiftChangeTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(onCallShiftChangeTrigger: Datadog.OnCallShiftChangeTrigger, startStepNames: [String]? = nil) {
            self.onCallShiftChangeTrigger = onCallShiftChangeTrigger
            self.startStepNames = startStepNames
        }
    }
}
