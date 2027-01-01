import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_16

extension Datadog.Path.V2.Ci.Pipelines.Events {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci.Pipelines.Events {
    public var search: Datadog.Path.V2.Ci.Pipelines.Events.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci.Pipelines.Events.Search {
    public func callAsFunction(
        filter: Datadog.CIAppPipelinesQueryFilter? = nil,
        options: Datadog.CIAppQueryOptions? = nil,
        page: Datadog.CIAppQueryPageOptions? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.CIAppPipelineEventsResponse {
        try await self.contract.v2.ci.pipelines.events.search(DatadogContracts2.V2.Ci.Pipelines.Events.Search.RequestValues.CallAsFunction(filter: filter, options: options, page: page, sort: sort))
    }
}
