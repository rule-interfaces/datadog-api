public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCreateRelationships: Hashable, Sendable, JSON.Coded {
        public var project: Datadog.ProjectRelationship
        public var assignee: Datadog.NullableUserRelationship?

        public init(project: Datadog.ProjectRelationship, assignee: Datadog.NullableUserRelationship? = nil) {
            self.project = project
            self.assignee = assignee
        }
    }
}
