public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.JiraIssueCreateAttributes
        public let type: Datadog.JiraIssueCreateData.TypeValue

        public init(attributes: Datadog.JiraIssueCreateAttributes) {
            self.attributes = attributes
            self.type = .issues
        }

        private init(attributes: Datadog.JiraIssueCreateAttributes, type: Datadog.JiraIssueCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.JiraIssueCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.JiraIssueCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issues
    }
}
