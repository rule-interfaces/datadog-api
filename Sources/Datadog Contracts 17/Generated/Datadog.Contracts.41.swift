public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(roleId: String) async throws(Datadog.Failure) -> Datadog.PermissionsResponse
            func create(roleId: String, _ request: DatadogContracts17.V2.Roles.Permissions.Request.Create) async throws(Datadog.Failure) -> Datadog.PermissionsResponse
            func delete(roleId: String, _ request: DatadogContracts17.V2.Roles.Permissions.Request.Delete) async throws(Datadog.Failure) -> Datadog.PermissionsResponse
        }
    }
}

extension DatadogContracts17.V2.Roles.Permissions: HTTP.Interface {}

extension DatadogContracts17.V2.Roles.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/roles"
        \.roleId
        "permissions"
    }
}

extension DatadogContracts17.V2.Roles.Permissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/roles"
        \.roleId
        "permissions"
        HTTP.Body.json(DatadogContracts17.V2.Roles.Permissions.Request.Create.self)
    }
}

extension DatadogContracts17.V2.Roles.Permissions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/roles"
        \.roleId
        "permissions"
        HTTP.Body.json(DatadogContracts17.V2.Roles.Permissions.Request.Delete.self)
    }
}

extension DatadogContracts17.V2.Roles.Permissions {
    public enum Request {}
}

extension DatadogContracts17.V2.Roles.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToPermissionData?

        public init(data: Datadog.RelationshipToPermissionData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.Roles.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToPermissionData?

        public init(data: Datadog.RelationshipToPermissionData? = nil) {
            self.data = data
        }
    }
}
