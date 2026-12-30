public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct UserDefinedRole: Sendable {
        package let contract: DatadogContracts.API
        package let roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func userDefinedRole(_ roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incidents.Config.UserDefinedRole { .init(contract: contract, roleId: roleId) }
}

extension Datadog.Path.V2.Incidents.Config.UserDefinedRole {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedRoleResponse {
        try await self.contract.v2.incidents.config.userDefinedRoles.get(roleId: self.roleId, DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.IncidentUserDefinedRolePatchDataRequest, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedRoleResponse {
        try await self.contract.v2.incidents.config.userDefinedRoles.update(
            roleId: self.roleId,
            DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.UpdateQuery(include: include),
            DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.config.userDefinedRoles.delete(roleId: self.roleId) }
}
