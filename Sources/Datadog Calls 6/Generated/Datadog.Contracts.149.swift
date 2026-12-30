public import Datadog_Calls_1
public import Datadog_Contracts_22
public import Datadog_Types_19
public import Datadog_Types_4

extension Datadog.Path.V1.LogsQueries {
    public struct List: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.LogsQueries {
    public var list: Datadog.Path.V1.LogsQueries.List { .init(contract: contract) }
}

extension Datadog.Path.V1.LogsQueries.List {
    public func callAsFunction(
        time: Datadog.LogsListRequestTime,
        index: String? = nil,
        limit: Int32? = nil,
        query: String? = nil,
        sort: DatadogContracts22.V1.LogsQueries.List.RequestValues.CallAsFunction.Sort? = nil,
        startAt: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.V1LogsListResponse {
        try await self.contract.v1.logsQueries.list(
            DatadogContracts22.V1.LogsQueries.List.RequestValues.CallAsFunction(time: time, index: index, limit: limit, query: query, sort: sort, startAt: startAt)
        )
    }
}
