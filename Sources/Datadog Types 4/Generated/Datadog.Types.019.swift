public import Coder
public import Datadog_Types_1
import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var fields: JSON?
        public var issueTypeId: String?
        public var jiraAccountId: String?
        public var projectId: String?
        public var templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(fields: JSON? = nil, issueTypeId: String? = nil, jiraAccountId: String? = nil, projectId: String? = nil, templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.fields = fields
            self.issueTypeId = issueTypeId
            self.jiraAccountId = jiraAccountId
            self.projectId = projectId
            self.templateId = templateId
        }
    }
}
