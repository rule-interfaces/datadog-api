public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthPersonaMappingCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OIDCCloudAuthPersonaMappingCreateAttributes
        public let type: Datadog.OIDCCloudAuthPersonaMappingCreateData.TypeValue

        public init(attributes: Datadog.OIDCCloudAuthPersonaMappingCreateAttributes) {
            self.attributes = attributes
            self.type = .customOidcIdentityMapping
        }

        private init(attributes: Datadog.OIDCCloudAuthPersonaMappingCreateAttributes, type: Datadog.OIDCCloudAuthPersonaMappingCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OIDCCloudAuthPersonaMappingCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OIDCCloudAuthPersonaMappingCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customOidcIdentityMapping = "custom_oidc_identity_mapping"
    }
}
