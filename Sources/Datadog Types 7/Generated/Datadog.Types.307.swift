import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("selfServiceTrigger")
        public var selfServiceTrigger: JSON
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(selfServiceTrigger: JSON, startStepNames: [String]? = nil) {
            self.selfServiceTrigger = selfServiceTrigger
            self.startStepNames = startStepNames
        }
    }
}
