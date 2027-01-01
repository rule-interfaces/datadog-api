public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_15
public import Datadog_Types_16
public import Datadog_Types_19
public import Datadog_Types_9

extension Datadog.Path.V2.Seats {
    public struct Users: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Seats {
    public var users: Datadog.Path.V2.Seats.Users { .init(contract: contract) }
}

extension Datadog.Path.V2.Seats.Users {
    public func list(productCode: String, pageLimit: Int64? = nil, pageCursor: String? = nil) async throws(Datadog.Failure) -> Datadog.SeatUserDataArray {
        try await self.contract.v2.seats.users.list(DatadogContracts10.V2.Seats.Users.Request.ListQuery(productCode: productCode, pageLimit: pageLimit, pageCursor: pageCursor))
    }

    public func create(data: Datadog.AssignSeatsUserRequestData? = nil) async throws(Datadog.Failure) -> Datadog.AssignSeatsUserResponse {
        try await self.contract.v2.seats.users.create(DatadogContracts10.V2.Seats.Users.Request.Create(data: data))
    }

    public func delete(data: Datadog.UnassignSeatsUserRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.seats.users.delete(DatadogContracts10.V2.Seats.Users.Request.Delete(data: data))
    }
}
