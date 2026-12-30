public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCloudAuthIntakeMappingDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GitHubCloudAuthIntakeMappingAttributesResponse
        public var id: String
        public let type: Datadog.GitHubCloudAuthIntakeMappingDataResponse.TypeValue

        public init(attributes: Datadog.GitHubCloudAuthIntakeMappingAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .githubOidcAuthIntakeMapping
        }

        private init(attributes: Datadog.GitHubCloudAuthIntakeMappingAttributesResponse, id: String, type: Datadog.GitHubCloudAuthIntakeMappingDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GitHubCloudAuthIntakeMappingDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitHubCloudAuthIntakeMappingDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubOidcAuthIntakeMapping = "github_oidc_auth_intake_mapping"
    }
}
