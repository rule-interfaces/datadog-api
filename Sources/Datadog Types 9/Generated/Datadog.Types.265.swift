import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("workflowTrigger")
        public var workflowTrigger: JSON
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(workflowTrigger: JSON, startStepNames: [String]? = nil) {
            self.workflowTrigger = workflowTrigger
            self.startStepNames = startStepNames
        }
    }
}
