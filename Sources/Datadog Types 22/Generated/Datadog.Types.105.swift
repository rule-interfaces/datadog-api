public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UserCreateAttributes
        public let type: Datadog.UserCreateData.TypeValue
        public var relationships: Datadog.UserRelationships?

        public init(attributes: Datadog.UserCreateAttributes, relationships: Datadog.UserRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .users
        }

        private init(attributes: Datadog.UserCreateAttributes, type: Datadog.UserCreateData.TypeValue, relationships: Datadog.UserRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.UserCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
