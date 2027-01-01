import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundEdge: Hashable, Sendable, JSON.Coded {
        @Named("branchName")
        public var branchName: String
        @Named("nextStepName")
        public var nextStepName: String

        public init(branchName: String, nextStepName: String) {
            self.branchName = branchName
            self.nextStepName = nextStepName
        }
    }
}
