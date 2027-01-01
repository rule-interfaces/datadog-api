public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_18
public import Datadog_Types_6

extension Datadog.Path.V2.Rum.Events {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Events {
    public var search: Datadog.Path.V2.Rum.Events.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Events.Search {
    public func callAsFunction(
        filter: Datadog.RUMQueryFilter? = nil,
        options: Datadog.RUMQueryOptions? = nil,
        page: Datadog.RUMQueryPageOptions? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.RUMEventsResponse {
        try await self.contract.v2.rum.events.search(DatadogContracts10.V2.Rum.Events.Search.RequestValues.CallAsFunction(filter: filter, options: options, page: page, sort: sort))
    }
}
