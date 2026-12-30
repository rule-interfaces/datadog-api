import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("onCallTrigger")
        public var onCallTrigger: Datadog.OnCallTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(onCallTrigger: Datadog.OnCallTrigger, startStepNames: [String]? = nil) {
            self.onCallTrigger = onCallTrigger
            self.startStepNames = startStepNames
        }
    }
}
