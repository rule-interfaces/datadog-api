public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct Roles: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var roles: Datadog.Path.V2.Roles { .init(contract: contract) }
}

extension Datadog.Path.V2.Roles {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filter: String? = nil, filterId: String? = nil) async throws(Datadog.Failure) -> Datadog.RolesResponse {
        try await self.contract.v2.roles.list(DatadogContracts17.V2.Roles.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, filter: filter, filterId: filterId))
    }

    public func create(data: Datadog.RoleCreateData) async throws(Datadog.Failure) -> Datadog.RoleCreateResponse {
        try await self.contract.v2.roles.create(DatadogContracts17.V2.Roles.Request.Create(data: data))
    }
}
