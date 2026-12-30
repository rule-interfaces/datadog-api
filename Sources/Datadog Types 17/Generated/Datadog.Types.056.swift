public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueTemplateCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.JiraIssueTemplateCreateRequestAttributes?
        public var type: String?

        public init(attributes: Datadog.JiraIssueTemplateCreateRequestAttributes? = nil, type: String? = nil) {
            self.attributes = attributes
            self.type = type
        }
    }
}
