public import Coder
public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueTemplateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.JiraIssueTemplateDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.JiraIssueTemplateData.TypeValue
        public var relationships: Datadog.JiraIssueTemplateDataRelationships?

        public init(attributes: Datadog.JiraIssueTemplateDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.JiraIssueTemplateDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .jiraIssueTemplate
        }

        private init(
            attributes: Datadog.JiraIssueTemplateDataAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.JiraIssueTemplateData.TypeValue,
            relationships: Datadog.JiraIssueTemplateDataRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.JiraIssueTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.JiraIssueTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jiraIssueTemplate = "jira-issue-template"
    }
}
