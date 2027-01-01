public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueTemplateDataAttributes: Hashable, Sendable, JSON.Coded {
        public var fields: JSON
        public var issueTypeId: String
        public var name: String
        public var projectId: String

        public init(fields: JSON, issueTypeId: String, name: String, projectId: String) {
            self.fields = fields
            self.issueTypeId = issueTypeId
            self.name = name
            self.projectId = projectId
        }
    }
}
