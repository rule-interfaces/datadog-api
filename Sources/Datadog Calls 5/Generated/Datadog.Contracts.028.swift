public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_19

extension Datadog.Path.V2.Spans {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Spans {
    public var events: Datadog.Path.V2.Spans.Events { .init(contract: contract) }
}

extension Datadog.Path.V2.Spans.Events {
    public func list(
        filterQuery: String? = nil,
        filterFrom: String? = nil,
        filterTo: String? = nil,
        sort: String? = nil,
        pageCursor: String? = nil,
        pageLimit: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.SpansListResponse {
        try await self.contract.v2.spans.events.list(
            DatadogContracts19.V2.Spans.Events.Request.ListQuery(filterQuery: filterQuery, filterFrom: filterFrom, filterTo: filterTo, sort: sort, pageCursor: pageCursor, pageLimit: pageLimit)
        )
    }
}
