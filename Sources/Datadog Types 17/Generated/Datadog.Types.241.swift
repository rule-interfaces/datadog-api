public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueCaseRelationships: Hashable, Sendable, JSON.Coded {
        public var assignee: Datadog.NullableUserRelationship?
        public var createdBy: Datadog.NullableUserRelationship?
        public var modifiedBy: Datadog.NullableUserRelationship?
        public var project: Datadog.ProjectRelationship?

        public init(
            assignee: Datadog.NullableUserRelationship? = nil,
            createdBy: Datadog.NullableUserRelationship? = nil,
            modifiedBy: Datadog.NullableUserRelationship? = nil,
            project: Datadog.ProjectRelationship? = nil
        ) {
            self.assignee = assignee
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
            self.project = project
        }
    }
}
