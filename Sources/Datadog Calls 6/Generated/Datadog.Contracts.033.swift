public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_18
public import Datadog_Types_6

extension Datadog.Path.V2.Role {
    public struct Permissions: Sendable {
        package let contract: DatadogContracts.API
        package let roleId: String
    }
}

extension Datadog.Path.V2.Role {
    public var permissions: Datadog.Path.V2.Role.Permissions { .init(contract: contract, roleId: roleId) }
}

extension Datadog.Path.V2.Role.Permissions {
    public func list() async throws(Datadog.Failure) -> Datadog.PermissionsResponse { try await self.contract.v2.roles.permissions.list(roleId: self.roleId) }

    public func create(data: Datadog.RelationshipToPermissionData? = nil) async throws(Datadog.Failure) -> Datadog.PermissionsResponse {
        try await self.contract.v2.roles.permissions.create(roleId: self.roleId, DatadogContracts17.V2.Roles.Permissions.Request.Create(data: data))
    }

    public func delete(data: Datadog.RelationshipToPermissionData? = nil) async throws(Datadog.Failure) -> Datadog.PermissionsResponse {
        try await self.contract.v2.roles.permissions.delete(roleId: self.roleId, DatadogContracts17.V2.Roles.Permissions.Request.Delete(data: data))
    }
}
