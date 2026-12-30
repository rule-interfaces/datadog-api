import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullServiceAccessToken: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.FullServiceAccessToken.TypeValue.serviceAccessTokens)
        public let type: Datadog.FullServiceAccessToken.TypeValue
        public var attributes: Datadog.FullServiceAccessTokenAttributes?
        public var id: String?
        public var relationships: Datadog.FullServiceAccessTokenRelationships?

        public init(attributes: Datadog.FullServiceAccessTokenAttributes? = nil, id: String? = nil, relationships: Datadog.FullServiceAccessTokenRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .serviceAccessTokens
        }

        private init(type: Datadog.FullServiceAccessToken.TypeValue, attributes: Datadog.FullServiceAccessTokenAttributes?, id: String?, relationships: Datadog.FullServiceAccessTokenRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.FullServiceAccessToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FullServiceAccessToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceAccessTokens = "service_access_tokens"
    }
}
