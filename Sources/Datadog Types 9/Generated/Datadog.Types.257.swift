public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizedClientRelationshipUserData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.UserAuthorizedClientRelationshipUserData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .users
        }

        private init(id: String, type: Datadog.UserAuthorizedClientRelationshipUserData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UserAuthorizedClientRelationshipUserData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserAuthorizedClientRelationshipUserData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
