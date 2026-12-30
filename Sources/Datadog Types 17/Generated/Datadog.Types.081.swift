public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCloudAuthPersonaMappingCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GitHubCloudAuthPersonaMappingCreateAttributes
        public let type: Datadog.GitHubCloudAuthPersonaMappingCreateData.TypeValue

        public init(attributes: Datadog.GitHubCloudAuthPersonaMappingCreateAttributes) {
            self.attributes = attributes
            self.type = .githubOidcAuthConfig
        }

        private init(attributes: Datadog.GitHubCloudAuthPersonaMappingCreateAttributes, type: Datadog.GitHubCloudAuthPersonaMappingCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GitHubCloudAuthPersonaMappingCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitHubCloudAuthPersonaMappingCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubOidcAuthConfig = "github_oidc_auth_config"
    }
}
