public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthProviderCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OIDCCloudAuthProviderCreateAttributes
        public let type: Datadog.OIDCCloudAuthProviderCreateData.TypeValue

        public init(attributes: Datadog.OIDCCloudAuthProviderCreateAttributes) {
            self.attributes = attributes
            self.type = .customOidcProviderConfig
        }

        private init(attributes: Datadog.OIDCCloudAuthProviderCreateAttributes, type: Datadog.OIDCCloudAuthProviderCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OIDCCloudAuthProviderCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OIDCCloudAuthProviderCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customOidcProviderConfig = "custom_oidc_provider_config"
    }
}
