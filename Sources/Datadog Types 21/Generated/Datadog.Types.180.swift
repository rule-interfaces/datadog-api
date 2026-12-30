import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalAccessToken: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.PersonalAccessToken.TypeValue.personalAccessTokens)
        public let type: Datadog.PersonalAccessToken.TypeValue
        public var attributes: Datadog.PersonalAccessTokenAttributes?
        public var id: String?
        public var relationships: Datadog.PersonalAccessTokenRelationships?

        public init(attributes: Datadog.PersonalAccessTokenAttributes? = nil, id: String? = nil, relationships: Datadog.PersonalAccessTokenRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .personalAccessTokens
        }

        private init(type: Datadog.PersonalAccessToken.TypeValue, attributes: Datadog.PersonalAccessTokenAttributes?, id: String?, relationships: Datadog.PersonalAccessTokenRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.PersonalAccessToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PersonalAccessToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case personalAccessTokens = "personal_access_tokens"
    }
}
