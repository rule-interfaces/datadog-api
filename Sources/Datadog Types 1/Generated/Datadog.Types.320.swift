import Coder_Macros
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeEventTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("changeEventTrigger")
        public var changeEventTrigger: JSON
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(changeEventTrigger: JSON, startStepNames: [String]? = nil) {
            self.changeEventTrigger = changeEventTrigger
            self.startStepNames = startStepNames
        }
    }
}
