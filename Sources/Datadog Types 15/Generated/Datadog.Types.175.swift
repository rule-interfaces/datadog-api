public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTeamPermission: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.UserTeamPermission.TypeValue
        public var attributes: Datadog.UserTeamPermissionAttributes?

        public init(id: String, attributes: Datadog.UserTeamPermissionAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .userTeamPermissions
        }

        private init(id: String, type: Datadog.UserTeamPermission.TypeValue, attributes: Datadog.UserTeamPermissionAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UserTeamPermission.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserTeamPermission {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userTeamPermissions = "user_team_permissions"
    }
}
