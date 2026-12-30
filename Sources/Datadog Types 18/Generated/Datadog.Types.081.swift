public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthIntakeMappingCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OIDCCloudAuthIntakeMappingCreateAttributes
        public let type: Datadog.OIDCCloudAuthIntakeMappingCreateData.TypeValue

        public init(attributes: Datadog.OIDCCloudAuthIntakeMappingCreateAttributes) {
            self.attributes = attributes
            self.type = .customOidcIntakeMapping
        }

        private init(attributes: Datadog.OIDCCloudAuthIntakeMappingCreateAttributes, type: Datadog.OIDCCloudAuthIntakeMappingCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OIDCCloudAuthIntakeMappingCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OIDCCloudAuthIntakeMappingCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customOidcIntakeMapping = "custom_oidc_intake_mapping"
    }
}
