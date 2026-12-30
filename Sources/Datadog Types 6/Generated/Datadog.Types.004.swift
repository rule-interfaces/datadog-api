import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToRoleData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RelationshipToRoleData.TypeValue.roles)
        public let type: Datadog.RelationshipToRoleData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .roles
        }

        private init(type: Datadog.RelationshipToRoleData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.RelationshipToRoleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToRoleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roles
    }
}
