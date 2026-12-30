public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleClone: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RoleCloneAttributes
        public let type: Datadog.RoleClone.TypeValue

        public init(attributes: Datadog.RoleCloneAttributes) {
            self.attributes = attributes
            self.type = .roles
        }

        private init(attributes: Datadog.RoleCloneAttributes, type: Datadog.RoleClone.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RoleClone.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoleClone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roles
    }
}
