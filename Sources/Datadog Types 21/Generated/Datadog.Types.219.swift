import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueTemplateDataRelationships: Hashable, Sendable, JSON.Coded {
        @Named("jira-account")
        public var jiraAccount: Datadog.JiraAccountRelationship

        public init(jiraAccount: Datadog.JiraAccountRelationship) {
            self.jiraAccount = jiraAccount
        }
    }
}
