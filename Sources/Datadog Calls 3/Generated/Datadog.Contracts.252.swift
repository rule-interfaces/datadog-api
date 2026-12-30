public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_23

extension Datadog.Path.V2.PrunedTrace {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let traceId: String
    }
}

extension Datadog.Path.V2.PrunedTrace {
    public func callAsFunction(_ traceId: String) -> Datadog.Path.V2.PrunedTrace.Item { .init(contract: contract, traceId: traceId) }
}

extension Datadog.Path.V2.PrunedTrace.Item {
    public func get(
        expandSpanId: Int64? = nil,
        timeHint: Int32? = nil,
        forceSource: String? = nil,
        includePath: [String]? = nil,
        tagInclude: [String]? = nil,
        tagExclude: [String]? = nil,
        onlyServiceEntrySpans: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.PrunedTraceResponse {
        try await self.contract.v2.prunedTrace.get(
            traceId: self.traceId,
            DatadogContracts17.V2.PrunedTrace.Request.GetQuery(
                expandSpanId: expandSpanId,
                timeHint: timeHint,
                forceSource: forceSource,
                includePath: includePath,
                tagInclude: tagInclude,
                tagExclude: tagExclude,
                onlyServiceEntrySpans: onlyServiceEntrySpans
            )
        )
    }
}
