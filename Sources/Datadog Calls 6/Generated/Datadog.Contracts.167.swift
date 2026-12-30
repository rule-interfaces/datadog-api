public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_18

extension Datadog.Path.V1 {
    public struct Query: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var query: Datadog.Path.V1.Query { .init(contract: contract) }
}

extension Datadog.Path.V1.Query {
    public func get(from: Int64, to: Int64, query: String) async throws(Datadog.Failure) -> Datadog.MetricsQueryResponse {
        try await self.contract.v1.query.get(DatadogContracts23.V1.Query.Request.GetQuery(from: from, to: to, query: query))
    }
}
