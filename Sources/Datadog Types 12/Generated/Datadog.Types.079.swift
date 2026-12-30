public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraAccountData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.JiraAccountAttributes
        public var id: String
        public let type: Datadog.JiraAccountData.TypeValue

        public init(attributes: Datadog.JiraAccountAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .jiraAccount
        }

        private init(attributes: Datadog.JiraAccountAttributes, id: String, type: Datadog.JiraAccountData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.JiraAccountData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.JiraAccountData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jiraAccount = "jira-account"
    }
}
