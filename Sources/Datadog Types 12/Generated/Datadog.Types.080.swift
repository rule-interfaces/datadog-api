import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueTemplateCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var fields: JSON?
        public var issueTypeId: String?
        @Named("jira-account")
        public var jiraAccount: Datadog.JiraIssueTemplateCreateRequestAttributesJiraAccount?
        public var name: String?
        public var projectId: String?

        public init(fields: JSON? = nil, issueTypeId: String? = nil, jiraAccount: Datadog.JiraIssueTemplateCreateRequestAttributesJiraAccount? = nil, name: String? = nil, projectId: String? = nil) {
            self.fields = fields
            self.issueTypeId = issueTypeId
            self.jiraAccount = jiraAccount
            self.name = name
            self.projectId = projectId
        }
    }
}
