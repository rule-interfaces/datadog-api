public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTeamPermissionAttributes: Hashable, Sendable, JSON.Coded {
        public var permissions: JSON?

        public init(permissions: JSON? = nil) {
            self.permissions = permissions
        }
    }
}
