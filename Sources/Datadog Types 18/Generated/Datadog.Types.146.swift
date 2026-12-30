public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthPersonaMappingDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OIDCCloudAuthPersonaMappingAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OIDCCloudAuthPersonaMappingDataResponse.TypeValue

        public init(attributes: Datadog.OIDCCloudAuthPersonaMappingAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .customOidcIdentityMapping
        }

        private init(attributes: Datadog.OIDCCloudAuthPersonaMappingAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.OIDCCloudAuthPersonaMappingDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OIDCCloudAuthPersonaMappingDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OIDCCloudAuthPersonaMappingDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customOidcIdentityMapping = "custom_oidc_identity_mapping"
    }
}
