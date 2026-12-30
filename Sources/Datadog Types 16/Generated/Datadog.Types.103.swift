public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppGitHubAccountData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CIAppGitHubAccountAttributes
        public var id: String
        public let type: Datadog.CIAppGitHubAccountData.TypeValue

        public init(attributes: Datadog.CIAppGitHubAccountAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ciGithubAccount
        }

        private init(attributes: Datadog.CIAppGitHubAccountAttributes, id: String, type: Datadog.CIAppGitHubAccountData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CIAppGitHubAccountData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CIAppGitHubAccountData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ciGithubAccount = "ci_github_account"
    }
}
