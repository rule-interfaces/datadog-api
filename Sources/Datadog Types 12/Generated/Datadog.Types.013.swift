public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueTemplateUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.JiraIssueTemplateUpdateRequestAttributes
        public let type: Datadog.JiraIssueTemplateUpdateRequestData.TypeValue

        public init(attributes: Datadog.JiraIssueTemplateUpdateRequestAttributes) {
            self.attributes = attributes
            self.type = .jiraIssueTemplate
        }

        private init(attributes: Datadog.JiraIssueTemplateUpdateRequestAttributes, type: Datadog.JiraIssueTemplateUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.JiraIssueTemplateUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.JiraIssueTemplateUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jiraIssueTemplate = "jira-issue-template"
    }
}
