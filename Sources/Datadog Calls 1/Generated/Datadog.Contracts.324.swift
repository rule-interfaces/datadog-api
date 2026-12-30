import Datadog_Contracts_8
public import Datadog_Types
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var events: Datadog.Path.V2.Events { .init(contract: contract) }
}

extension Datadog.Path.V2.Events {
    public func list(
        filterQuery: String? = nil,
        filterFrom: String? = nil,
        filterTo: String? = nil,
        sort: String? = nil,
        pageCursor: String? = nil,
        pageLimit: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.EventsListResponse {
        try await self.contract.v2.events.list(
            DatadogContracts8.V2.Events.Request.ListQuery(filterQuery: filterQuery, filterFrom: filterFrom, filterTo: filterTo, sort: sort, pageCursor: pageCursor, pageLimit: pageLimit)
        )
    }

    public func create(data: Datadog.EventCreateRequest) async throws(Datadog.Failure) -> Datadog.EventCreateResponsePayload {
        try await self.contract.v2.events.create(DatadogContracts8.V2.Events.Request.Create(data: data))
    }
}
