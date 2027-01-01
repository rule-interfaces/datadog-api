public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleCloneAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var receivesPermissionsFrom: [String]?

        public init(name: String, receivesPermissionsFrom: [String]? = nil) {
            self.name = name
            self.receivesPermissionsFrom = receivesPermissionsFrom
        }
    }
}
