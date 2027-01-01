import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_3

extension Datadog.Path.V2.Events {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Events {
    public var search: Datadog.Path.V2.Events.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Events.Search {
    public func callAsFunction(
        filter: Datadog.EventsQueryFilter? = nil,
        options: Datadog.EventsQueryOptions? = nil,
        page: Datadog.EventsRequestPage? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.EventsListResponse {
        try await self.contract.v2.events.search(DatadogContracts3.V2.Events.Search.RequestValues.CallAsFunction(filter: filter, options: options, page: page, sort: sort))
    }
}
