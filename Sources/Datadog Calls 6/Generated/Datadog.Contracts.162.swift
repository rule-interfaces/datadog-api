public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_18

extension Datadog.Path.V1.Monitor.Groups {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Monitor.Groups {
    public var search: Datadog.Path.V1.Monitor.Groups.Search { .init(contract: contract) }
}

extension Datadog.Path.V1.Monitor.Groups.Search {
    public func callAsFunction(query: String? = nil, page: Int64? = nil, perPage: Int64? = nil, sort: String? = nil) async throws(Datadog.Failure) -> Datadog.MonitorGroupSearchResponse {
        try await self.contract.v1.monitor.groups.search(DatadogContracts23.V1.Monitor.Groups.Search.RequestValues.CallAsFunctionQuery(query: query, page: page, perPage: perPage, sort: sort))
    }
}
