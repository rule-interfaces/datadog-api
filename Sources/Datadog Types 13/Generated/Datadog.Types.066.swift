public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permission: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.Permission.TypeValue
        public var attributes: Datadog.PermissionAttributes?
        public var id: String?

        public init(attributes: Datadog.PermissionAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .permissions
        }

        private init(type: Datadog.Permission.TypeValue, attributes: Datadog.PermissionAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.Permission.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Permission {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permissions
    }
}
