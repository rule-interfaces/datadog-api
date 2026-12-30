public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppGitHubAccountUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CIAppGitHubAccountUpdateRequestAttributes
        public let type: Datadog.CIAppGitHubAccountUpdateRequestData.TypeValue

        public init(attributes: Datadog.CIAppGitHubAccountUpdateRequestAttributes) {
            self.attributes = attributes
            self.type = .ciGithubAccount
        }

        private init(attributes: Datadog.CIAppGitHubAccountUpdateRequestAttributes, type: Datadog.CIAppGitHubAccountUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CIAppGitHubAccountUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CIAppGitHubAccountUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ciGithubAccount = "ci_github_account"
    }
}
