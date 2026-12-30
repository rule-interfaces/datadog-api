import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("formTrigger")
        public var formTrigger: Datadog.FormTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(formTrigger: Datadog.FormTrigger, startStepNames: [String]? = nil) {
            self.formTrigger = formTrigger
            self.startStepNames = startStepNames
        }
    }
}
