public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachJiraIssueRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var jiraIssueUrl: String

        public init(jiraIssueUrl: String) {
            self.jiraIssueUrl = jiraIssueUrl
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachLinearIssueRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var linearIssueUrl: String

        public init(linearIssueUrl: String) {
            self.linearIssueUrl = linearIssueUrl
        }
    }
}
