public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachJiraIssueRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AttachJiraIssueRequestData.TypeValue
        public var attributes: Datadog.AttachJiraIssueRequestDataAttributes?
        public var relationships: Datadog.AttachJiraIssueRequestDataRelationships?

        public init(attributes: Datadog.AttachJiraIssueRequestDataAttributes? = nil, relationships: Datadog.AttachJiraIssueRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .jiraIssues
        }

        private init(type: Datadog.AttachJiraIssueRequestData.TypeValue, attributes: Datadog.AttachJiraIssueRequestDataAttributes?, relationships: Datadog.AttachJiraIssueRequestDataRelationships?) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.AttachJiraIssueRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AttachJiraIssueRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jiraIssues = "jira_issues"
    }
}
