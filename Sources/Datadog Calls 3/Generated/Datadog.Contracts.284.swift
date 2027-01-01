public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_19

extension Datadog.Path.V2.Spans.Events {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Spans.Events {
    public var search: Datadog.Path.V2.Spans.Events.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Spans.Events.Search {
    public func callAsFunction(data: Datadog.SpansListRequestData? = nil) async throws(Datadog.Failure) -> Datadog.SpansListResponse {
        try await self.contract.v2.spans.events.search(DatadogContracts12.V2.Spans.Events.Search.RequestValues.CallAsFunction(data: data))
    }
}
