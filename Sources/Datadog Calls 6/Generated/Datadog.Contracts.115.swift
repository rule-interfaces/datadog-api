public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_3

extension Datadog.Path.V1.Graph {
    public struct Snapshot: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Graph {
    public var snapshot: Datadog.Path.V1.Graph.Snapshot { .init(contract: contract) }
}

extension Datadog.Path.V1.Graph.Snapshot {
    public func get(
        start: Int64,
        end: Int64,
        metricQuery: String? = nil,
        eventQuery: String? = nil,
        graphDef: String? = nil,
        title: String? = nil,
        height: Int64? = nil,
        width: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.GraphSnapshot {
        try await self.contract.v1.graph.snapshot.get(
            DatadogContracts22.V1.Graph.Snapshot.Request.GetQuery(
                start: start,
                end: end,
                metricQuery: metricQuery,
                eventQuery: eventQuery,
                graphDef: graphDef,
                title: title,
                height: height,
                width: width
            )
        )
    }
}
