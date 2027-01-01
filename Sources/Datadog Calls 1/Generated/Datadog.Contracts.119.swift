public import Coder
import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_16
public import IETF_RFC_3339

extension Datadog.Path.V2.Ci.Pipelines {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci.Pipelines {
    public var events: Datadog.Path.V2.Ci.Pipelines.Events { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci.Pipelines.Events {
    public func list(
        filterQuery: String? = nil,
        filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sort: String? = nil,
        pageCursor: String? = nil,
        pageLimit: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.CIAppPipelineEventsResponse {
        try await self.contract.v2.ci.pipelines.events.list(
            DatadogContracts2.V2.Ci.Pipelines.Events.Request.ListQuery(filterQuery: filterQuery, filterFrom: filterFrom, filterTo: filterTo, sort: sort, pageCursor: pageCursor, pageLimit: pageLimit)
        )
    }
}
