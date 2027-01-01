public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_18

extension Datadog.Path.V2.Rum {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum {
    public var events: Datadog.Path.V2.Rum.Events { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Events {
    public func list(
        filterQuery: String? = nil,
        filterFrom: String? = nil,
        filterTo: String? = nil,
        sort: String? = nil,
        pageCursor: String? = nil,
        pageLimit: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.RUMEventsResponse {
        try await self.contract.v2.rum.events.list(
            DatadogContracts10.V2.Rum.Events.Request.ListQuery(filterQuery: filterQuery, filterFrom: filterFrom, filterTo: filterTo, sort: sort, pageCursor: pageCursor, pageLimit: pageLimit)
        )
    }
}
