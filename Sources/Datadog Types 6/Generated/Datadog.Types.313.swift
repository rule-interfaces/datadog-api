public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToUserTeamPermissionData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RelationshipToUserTeamPermissionData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .userTeamPermissions
        }

        private init(id: String, type: Datadog.RelationshipToUserTeamPermissionData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToUserTeamPermissionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToUserTeamPermissionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userTeamPermissions = "user_team_permissions"
    }
}
