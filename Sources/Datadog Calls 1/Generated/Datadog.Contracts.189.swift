public import Datadog_Contracts_6
public import Datadog_Types_2
public import Datadog_Types_20

extension Datadog.Path.V2.Cost {
    public struct CustomCosts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var customCosts: Datadog.Path.V2.Cost.CustomCosts { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.CustomCosts {
    public func list(
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil,
        filterStatus: String? = nil,
        filterName: String? = nil,
        filterProvider: [String]? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.CustomCostsFileListResponse {
        try await self.contract.v2.cost.customCosts.list(
            DatadogContracts6.V2.Cost.CustomCosts.Request.ListQuery(
                pageNumber: pageNumber,
                pageSize: pageSize,
                filterStatus: filterStatus,
                filterName: filterName,
                filterProvider: filterProvider,
                sort: sort
            )
        )
    }

    public func replace(
        _ query: DatadogContracts6.V2.Cost.CustomCosts.Request.ReplaceQuery,
        _ request: [Datadog.CustomCostsFileLineItem]
    ) async throws(Datadog.Failure) -> Datadog.CustomCostsFileUploadResponse {
        try await self.contract.v2.cost.customCosts.replace(query, request)
    }
}
