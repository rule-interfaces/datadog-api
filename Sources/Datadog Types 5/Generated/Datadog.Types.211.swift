public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageJiraIssueRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.OnCallPageJiraIssueRelationshipData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .jiraIssues
        }

        private init(id: String, type: Datadog.OnCallPageJiraIssueRelationshipData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OnCallPageJiraIssueRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OnCallPageJiraIssueRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jiraIssues = "jira_issues"
    }
}
