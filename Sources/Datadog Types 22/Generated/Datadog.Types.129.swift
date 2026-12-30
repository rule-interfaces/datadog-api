import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.User.TypeValue.users)
        public let type: Datadog.User.TypeValue
        public var attributes: Datadog.UserAttributes?
        public var id: String?
        public var relationships: Datadog.UserResponseRelationships?

        public init(attributes: Datadog.UserAttributes? = nil, id: String? = nil, relationships: Datadog.UserResponseRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .users
        }

        private init(type: Datadog.User.TypeValue, attributes: Datadog.UserAttributes?, id: String?, relationships: Datadog.UserResponseRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.User.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
