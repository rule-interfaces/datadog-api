import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("caseTrigger")
        public var caseTrigger: Datadog.CaseTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(caseTrigger: Datadog.CaseTrigger, startStepNames: [String]? = nil) {
            self.caseTrigger = caseTrigger
            self.startStepNames = startStepNames
        }
    }
}
