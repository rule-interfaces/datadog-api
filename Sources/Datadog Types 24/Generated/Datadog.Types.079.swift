public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueTemplatesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.JiraIssueTemplateData]
        public var included: [Datadog.JiraAccountData]?

        public init(data: [Datadog.JiraIssueTemplateData], included: [Datadog.JiraAccountData]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
