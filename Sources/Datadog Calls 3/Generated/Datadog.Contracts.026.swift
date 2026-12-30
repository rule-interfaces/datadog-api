public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_24

extension Datadog.Path.V2.LlmObs.V1.Spans {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.Spans {
    public var events: Datadog.Path.V2.LlmObs.V1.Spans.Events { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Spans.Events {
    public func list(
        filterFrom: String? = nil,
        filterTo: String? = nil,
        filterQuery: String? = nil,
        filterSpanId: String? = nil,
        filterTraceId: String? = nil,
        filterSpanKind: String? = nil,
        filterSpanName: String? = nil,
        filterMlApp: String? = nil,
        pageLimit: Int64? = nil,
        pageCursor: String? = nil,
        sort: String? = nil,
        includeAttachments: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.LLMObsSpansResponse {
        try await self.contract.v2.llmObs.v1.spans.events.list(
            DatadogContracts13.V2.LlmObs.V1.Spans.Events.Request.ListQuery(
                filterFrom: filterFrom,
                filterTo: filterTo,
                filterQuery: filterQuery,
                filterSpanId: filterSpanId,
                filterTraceId: filterTraceId,
                filterSpanKind: filterSpanKind,
                filterSpanName: filterSpanName,
                filterMlApp: filterMlApp,
                pageLimit: pageLimit,
                pageCursor: pageCursor,
                sort: sort,
                includeAttachments: includeAttachments
            )
        )
    }
}
