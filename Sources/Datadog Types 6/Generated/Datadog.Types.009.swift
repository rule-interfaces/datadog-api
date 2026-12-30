import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToPermissionData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RelationshipToPermissionData.TypeValue.permissions)
        public let type: Datadog.RelationshipToPermissionData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .permissions
        }

        private init(type: Datadog.RelationshipToPermissionData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.RelationshipToPermissionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToPermissionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permissions
    }
}
