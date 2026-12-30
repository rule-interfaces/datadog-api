public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedPersonalAccessToken: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.UpdatedPersonalAccessToken.TypeValue
        public var attributes: Datadog.PersonalAccessTokenAttributes?
        public var relationships: Datadog.UpdatedPersonalAccessTokenRelationships?

        public init(id: String, attributes: Datadog.PersonalAccessTokenAttributes? = nil, relationships: Datadog.UpdatedPersonalAccessTokenRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .personalAccessTokens
        }

        private init(
            id: String,
            type: Datadog.UpdatedPersonalAccessToken.TypeValue,
            attributes: Datadog.PersonalAccessTokenAttributes?,
            relationships: Datadog.UpdatedPersonalAccessTokenRelationships?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.UpdatedPersonalAccessToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdatedPersonalAccessToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case personalAccessTokens = "personal_access_tokens"
    }
}
