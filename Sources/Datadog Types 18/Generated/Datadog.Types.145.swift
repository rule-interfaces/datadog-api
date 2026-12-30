public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthIntakeMappingDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OIDCCloudAuthIntakeMappingAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OIDCCloudAuthIntakeMappingDataResponse.TypeValue

        public init(attributes: Datadog.OIDCCloudAuthIntakeMappingAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .customOidcIntakeMapping
        }

        private init(attributes: Datadog.OIDCCloudAuthIntakeMappingAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.OIDCCloudAuthIntakeMappingDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OIDCCloudAuthIntakeMappingDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OIDCCloudAuthIntakeMappingDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customOidcIntakeMapping = "custom_oidc_intake_mapping"
    }
}
