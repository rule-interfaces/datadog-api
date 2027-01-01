import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_17

extension Datadog.Path.V2.Deletion {
    public struct Requests: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Deletion {
    public var requests: Datadog.Path.V2.Deletion.Requests { .init(contract: contract) }
}

extension Datadog.Path.V2.Deletion.Requests {
    public func list(
        nextPage: String? = nil,
        product: String? = nil,
        query: String? = nil,
        status: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.GetDataDeletionsResponseBody {
        try await self.contract.v2.deletion.requests.list(
            DatadogContracts3.V2.Deletion.Requests.Request.ListQuery(nextPage: nextPage, product: product, query: query, status: status, pageSize: pageSize)
        )
    }
}
