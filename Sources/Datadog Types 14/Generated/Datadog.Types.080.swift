public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryRole: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RestrictionQueryRoleAttribute
        public var id: String
        public let type: Datadog.RestrictionQueryRole.TypeValue

        public init(attributes: Datadog.RestrictionQueryRoleAttribute, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .roles
        }

        private init(attributes: Datadog.RestrictionQueryRoleAttribute, id: String, type: Datadog.RestrictionQueryRole.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RestrictionQueryRole.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RestrictionQueryRole {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roles
    }
}
