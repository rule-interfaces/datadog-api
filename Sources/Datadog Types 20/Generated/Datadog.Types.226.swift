import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowDataRelationships: Hashable, Sendable, JSON.Coded {
        public var creator: Datadog.WorkflowUserRelationship?
        public var owner: Datadog.WorkflowUserRelationship?
        @Named("runAs")
        public var runAs: Datadog.WorkflowUserRelationship?

        public init(creator: Datadog.WorkflowUserRelationship? = nil, owner: Datadog.WorkflowUserRelationship? = nil, runAs: Datadog.WorkflowUserRelationship? = nil) {
            self.creator = creator
            self.owner = owner
            self.runAs = runAs
        }
    }
}
