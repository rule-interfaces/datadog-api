public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_6

extension Datadog.Path.V2.Role {
    public struct Users: Sendable {
        package let contract: DatadogContracts.API
        package let roleId: String
    }
}

extension Datadog.Path.V2.Role {
    public var users: Datadog.Path.V2.Role.Users { .init(contract: contract, roleId: roleId) }
}

extension Datadog.Path.V2.Role.Users {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filter: String? = nil) async throws(Datadog.Failure) -> Datadog.UsersResponse {
        try await self.contract.v2.roles.users.list(roleId: self.roleId, DatadogContracts17.V2.Roles.Users.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, filter: filter))
    }

    public func create(data: Datadog.RelationshipToUserData) async throws(Datadog.Failure) -> Datadog.UsersResponse {
        try await self.contract.v2.roles.users.create(roleId: self.roleId, DatadogContracts17.V2.Roles.Users.Request.Create(data: data))
    }

    public func delete(data: Datadog.RelationshipToUserData) async throws(Datadog.Failure) -> Datadog.UsersResponse {
        try await self.contract.v2.roles.users.delete(roleId: self.roleId, DatadogContracts17.V2.Roles.Users.Request.Delete(data: data))
    }
}
