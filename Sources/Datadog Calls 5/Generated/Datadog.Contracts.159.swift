public import Datadog_Calls_1
public import Datadog_Contracts_21
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct Users: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var users: Datadog.Path.V2.Users { .init(contract: contract) }
}

extension Datadog.Path.V2.Users {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        sortDir: DatadogContracts21.V2.Users.Request.ListQuery.SortDir? = nil,
        filter: String? = nil,
        filterStatus: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.UsersResponse {
        try await self.contract.v2.users.list(
            DatadogContracts21.V2.Users.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, sortDir: sortDir, filter: filter, filterStatus: filterStatus)
        )
    }

    public func create(data: Datadog.UserCreateData) async throws(Datadog.Failure) -> Datadog.UserResponse {
        try await self.contract.v2.users.create(DatadogContracts21.V2.Users.Request.Create(data: data))
    }
}
