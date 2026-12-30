public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18
public import Datadog_Types_4

extension Datadog.Path.V2.Logs.Events {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs.Events {
    public var search: Datadog.Path.V2.Logs.Events.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Logs.Events.Search {
    public func callAsFunction(
        filter: Datadog.LogsQueryFilter? = nil,
        options: Datadog.LogsQueryOptions? = nil,
        page: Datadog.LogsListRequestPage? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.LogsListResponse {
        try await self.contract.v2.logs.events.search(DatadogContracts14.V2.Logs.Events.Search.RequestValues.CallAsFunction(filter: filter, options: options, page: page, sort: sort))
    }
}
