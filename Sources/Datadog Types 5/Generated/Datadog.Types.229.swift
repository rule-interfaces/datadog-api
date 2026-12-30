import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("notebookTrigger")
        public var notebookTrigger: JSON
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(notebookTrigger: JSON, startStepNames: [String]? = nil) {
            self.notebookTrigger = notebookTrigger
            self.startStepNames = startStepNames
        }
    }
}
