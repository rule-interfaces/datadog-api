public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18

extension Datadog.Path.V1.Monitor {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Monitor {
    public var search: Datadog.Path.V1.Monitor.Search { .init(contract: contract) }
}

extension Datadog.Path.V1.Monitor.Search {
    public func callAsFunction(query: String? = nil, page: Int64? = nil, perPage: Int64? = nil, sort: String? = nil) async throws(Datadog.Failure) -> Datadog.MonitorSearchResponse {
        try await self.contract.v1.monitor.search(DatadogContracts14.V1.Monitor.Search.RequestValues.CallAsFunctionQuery(query: query, page: page, perPage: perPage, sort: sort))
    }
}
