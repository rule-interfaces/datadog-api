import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccessToken: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ServiceAccessToken.TypeValue.serviceAccessTokens)
        public let type: Datadog.ServiceAccessToken.TypeValue
        public var attributes: Datadog.ServiceAccessTokenAttributes?
        public var id: String?
        public var relationships: Datadog.ServiceAccessTokenRelationships?

        public init(attributes: Datadog.ServiceAccessTokenAttributes? = nil, id: String? = nil, relationships: Datadog.ServiceAccessTokenRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .serviceAccessTokens
        }

        private init(type: Datadog.ServiceAccessToken.TypeValue, attributes: Datadog.ServiceAccessTokenAttributes?, id: String?, relationships: Datadog.ServiceAccessTokenRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.ServiceAccessToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceAccessToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceAccessTokens = "service_access_tokens"
    }
}
