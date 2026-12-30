public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct Role: Sendable {
        package let contract: DatadogContracts.API
        package let roleId: String
    }
}

extension Datadog.Path.V2 {
    public func role(_ roleId: String) -> Datadog.Path.V2.Role { .init(contract: contract, roleId: roleId) }
}

extension Datadog.Path.V2.Role {
    public func get() async throws(Datadog.Failure) -> Datadog.RoleResponse { try await self.contract.v2.roles.get(roleId: self.roleId) }

    public func update(data: Datadog.RoleUpdateData) async throws(Datadog.Failure) -> Datadog.RoleUpdateResponse {
        try await self.contract.v2.roles.update(roleId: self.roleId, DatadogContracts17.V2.Roles.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.roles.delete(roleId: self.roleId) }

    public func clone(data: Datadog.RoleClone) async throws(Datadog.Failure) -> Datadog.RoleResponse {
        try await self.contract.v2.roles.clone(roleId: self.roleId, DatadogContracts17.V2.Roles.Request.Clone(data: data))
    }
}
