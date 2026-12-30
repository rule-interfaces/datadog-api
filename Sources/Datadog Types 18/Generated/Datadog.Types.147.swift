public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthProviderDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OIDCCloudAuthProviderAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OIDCCloudAuthProviderDataResponse.TypeValue

        public init(attributes: Datadog.OIDCCloudAuthProviderAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .customOidcProviderConfig
        }

        private init(attributes: Datadog.OIDCCloudAuthProviderAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.OIDCCloudAuthProviderDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OIDCCloudAuthProviderDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OIDCCloudAuthProviderDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customOidcProviderConfig = "custom_oidc_provider_config"
    }
}
