import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullPersonalAccessToken: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.FullPersonalAccessToken.TypeValue.personalAccessTokens)
        public let type: Datadog.FullPersonalAccessToken.TypeValue
        public var attributes: Datadog.FullPersonalAccessTokenAttributes?
        public var id: String?
        public var relationships: Datadog.FullPersonalAccessTokenRelationships?

        public init(attributes: Datadog.FullPersonalAccessTokenAttributes? = nil, id: String? = nil, relationships: Datadog.FullPersonalAccessTokenRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .personalAccessTokens
        }

        private init(
            type: Datadog.FullPersonalAccessToken.TypeValue,
            attributes: Datadog.FullPersonalAccessTokenAttributes?,
            id: String?,
            relationships: Datadog.FullPersonalAccessTokenRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.FullPersonalAccessToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FullPersonalAccessToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case personalAccessTokens = "personal_access_tokens"
    }
}
