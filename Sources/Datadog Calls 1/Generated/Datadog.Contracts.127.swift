import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_16

extension Datadog.Path.V2.Ci.Tests.Events {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci.Tests.Events {
    public var search: Datadog.Path.V2.Ci.Tests.Events.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci.Tests.Events.Search {
    public func callAsFunction(
        filter: Datadog.CIAppTestsQueryFilter? = nil,
        options: Datadog.CIAppQueryOptions? = nil,
        page: Datadog.CIAppQueryPageOptions? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.CIAppTestEventsResponse {
        try await self.contract.v2.ci.tests.events.search(DatadogContracts2.V2.Ci.Tests.Events.Search.RequestValues.CallAsFunction(filter: filter, options: options, page: page, sort: sort))
    }
}
