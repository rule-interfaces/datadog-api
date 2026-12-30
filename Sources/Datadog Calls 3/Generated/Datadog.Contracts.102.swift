public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_18
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339

extension Datadog.Path.V2.Logs {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs {
    public var events: Datadog.Path.V2.Logs.Events { .init(contract: contract) }
}

extension Datadog.Path.V2.Logs.Events {
    public func list(
        filterQuery: String? = nil,
        filterIndexes: Datadog.Joined<String>? = nil,
        filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterStorageTier: DatadogContracts14.V2.Logs.Events.Request.ListQuery.FilterStorageTier? = nil,
        sort: String? = nil,
        pageCursor: String? = nil,
        pageLimit: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.LogsListResponse {
        try await self.contract.v2.logs.events.list(
            DatadogContracts14.V2.Logs.Events.Request.ListQuery(
                filterQuery: filterQuery,
                filterIndexes: filterIndexes,
                filterFrom: filterFrom,
                filterTo: filterTo,
                filterStorageTier: filterStorageTier,
                sort: sort,
                pageCursor: pageCursor,
                pageLimit: pageLimit
            )
        )
    }
}
