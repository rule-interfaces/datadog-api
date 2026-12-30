public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedServiceAccessToken: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.UpdatedServiceAccessToken.TypeValue
        public var attributes: Datadog.ServiceAccessTokenAttributes?
        public var relationships: Datadog.UpdatedServiceAccessTokenRelationships?

        public init(id: String, attributes: Datadog.ServiceAccessTokenAttributes? = nil, relationships: Datadog.UpdatedServiceAccessTokenRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .serviceAccessTokens
        }

        private init(id: String, type: Datadog.UpdatedServiceAccessToken.TypeValue, attributes: Datadog.ServiceAccessTokenAttributes?, relationships: Datadog.UpdatedServiceAccessTokenRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.UpdatedServiceAccessToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdatedServiceAccessToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceAccessTokens = "service_access_tokens"
    }
}
