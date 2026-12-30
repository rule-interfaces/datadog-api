public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessTokenListItem: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PersonalAccessTokenAttributes?
        public var id: String?
        public var relationships: Datadog.AccessTokenListItemRelationships?
        public var type: Datadog.AccessTokenListItem.TypeValue?

        public init(
            attributes: Datadog.PersonalAccessTokenAttributes? = nil,
            id: String? = nil,
            relationships: Datadog.AccessTokenListItemRelationships? = nil,
            type: Datadog.AccessTokenListItem.TypeValue? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.AccessTokenListItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "personal_access_tokens": .personalAccessTokens
            case "service_access_tokens": .serviceAccessTokens
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .personalAccessTokens: "personal_access_tokens"
        case .serviceAccessTokens: "service_access_tokens"
        case .other(let value): value
        }
    }
}

extension Datadog.AccessTokenListItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personalAccessTokens
        case serviceAccessTokens
        case other(String)
    }
}
