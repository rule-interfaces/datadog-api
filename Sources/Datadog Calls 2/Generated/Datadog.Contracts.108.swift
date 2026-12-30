public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct UserDefinedRoles: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var userDefinedRoles: Datadog.Path.V2.Incidents.Config.UserDefinedRoles { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.UserDefinedRoles {
    public func list(filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedRolesResponse {
        try await self.contract.v2.incidents.config.userDefinedRoles.list(
            DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.ListQuery(filterIncidentType: filterIncidentType, include: include)
        )
    }

    public func create(data: Datadog.IncidentUserDefinedRoleDataRequest, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedRoleResponse {
        try await self.contract.v2.incidents.config.userDefinedRoles.create(
            DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.CreateQuery(include: include),
            DatadogContracts10.V2.Incidents.Config.UserDefinedRoles.Request.Create(data: data)
        )
    }
}
