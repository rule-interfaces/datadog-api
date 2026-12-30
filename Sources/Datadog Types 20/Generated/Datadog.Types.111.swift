public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateJiraIssueRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateJiraIssueRequestData.TypeValue
        public var attributes: Datadog.CreateJiraIssueRequestDataAttributes?
        public var relationships: Datadog.CreateJiraIssueRequestDataRelationships?

        public init(attributes: Datadog.CreateJiraIssueRequestDataAttributes? = nil, relationships: Datadog.CreateJiraIssueRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .jiraIssues
        }

        private init(type: Datadog.CreateJiraIssueRequestData.TypeValue, attributes: Datadog.CreateJiraIssueRequestDataAttributes?, relationships: Datadog.CreateJiraIssueRequestDataRelationships?) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.CreateJiraIssueRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateJiraIssueRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jiraIssues = "jira_issues"
    }
}
