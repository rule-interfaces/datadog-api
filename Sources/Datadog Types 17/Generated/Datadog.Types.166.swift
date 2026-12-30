public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCloudAuthPersonaMappingDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GitHubCloudAuthPersonaMappingAttributesResponse
        public var id: String
        public let type: Datadog.GitHubCloudAuthPersonaMappingDataResponse.TypeValue

        public init(attributes: Datadog.GitHubCloudAuthPersonaMappingAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .githubOidcAuthConfig
        }

        private init(attributes: Datadog.GitHubCloudAuthPersonaMappingAttributesResponse, id: String, type: Datadog.GitHubCloudAuthPersonaMappingDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GitHubCloudAuthPersonaMappingDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitHubCloudAuthPersonaMappingDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubOidcAuthConfig = "github_oidc_auth_config"
    }
}
