public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_22

extension Datadog.Path.V2.Trace {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let traceId: String
    }
}

extension Datadog.Path.V2.Trace {
    public func callAsFunction(_ traceId: String) -> Datadog.Path.V2.Trace.Item { .init(contract: contract, traceId: traceId) }
}

extension Datadog.Path.V2.Trace.Item {
    public func get(includeFields: [String]? = nil) async throws(Datadog.Failure) -> Datadog.TraceResponse {
        try await self.contract.v2.trace.get(traceId: self.traceId, DatadogContracts21.V2.Trace.Request.GetQuery(includeFields: includeFields))
    }
}
