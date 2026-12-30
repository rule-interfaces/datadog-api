public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizedClientData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UserAuthorizedClientAttributes
        public var id: String
        public var relationships: Datadog.UserAuthorizedClientRelationships
        public let type: Datadog.UserAuthorizedClientData.TypeValue

        public init(attributes: Datadog.UserAuthorizedClientAttributes, id: String, relationships: Datadog.UserAuthorizedClientRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .userAuthorizedClients
        }

        private init(attributes: Datadog.UserAuthorizedClientAttributes, id: String, relationships: Datadog.UserAuthorizedClientRelationships, type: Datadog.UserAuthorizedClientData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.UserAuthorizedClientData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserAuthorizedClientData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userAuthorizedClients = "user_authorized_clients"
    }
}
