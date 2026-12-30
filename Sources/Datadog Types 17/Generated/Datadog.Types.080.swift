public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCloudAuthIntakeMappingCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GitHubCloudAuthIntakeMappingCreateAttributes
        public let type: Datadog.GitHubCloudAuthIntakeMappingCreateData.TypeValue

        public init(attributes: Datadog.GitHubCloudAuthIntakeMappingCreateAttributes) {
            self.attributes = attributes
            self.type = .githubOidcAuthIntakeMapping
        }

        private init(attributes: Datadog.GitHubCloudAuthIntakeMappingCreateAttributes, type: Datadog.GitHubCloudAuthIntakeMappingCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GitHubCloudAuthIntakeMappingCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitHubCloudAuthIntakeMappingCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubOidcAuthIntakeMapping = "github_oidc_auth_intake_mapping"
    }
}
