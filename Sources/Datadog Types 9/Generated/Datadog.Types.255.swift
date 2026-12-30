public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizedClientRelationshipScopeData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.UserAuthorizedClientRelationshipScopeData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .scopes
        }

        private init(id: String, type: Datadog.UserAuthorizedClientRelationshipScopeData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UserAuthorizedClientRelationshipScopeData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserAuthorizedClientRelationshipScopeData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scopes
    }
}
