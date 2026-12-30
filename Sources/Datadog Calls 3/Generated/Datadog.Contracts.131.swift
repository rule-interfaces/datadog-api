public import Datadog_Calls_1
public import Datadog_Contracts_15
public import Datadog_Types_21

extension Datadog.Path.V2.ModelLabApi {
    public struct FacetValues: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ModelLabApi {
    public var facetValues: Datadog.Path.V2.ModelLabApi.FacetValues { .init(contract: contract) }
}

extension Datadog.Path.V2.ModelLabApi.FacetValues {
    public func list(
        filterProjectId: Int64,
        facetType: DatadogContracts15.V2.ModelLabApi.FacetValues.Request.ListQuery.FacetType,
        facetName: String
    ) async throws(Datadog.Failure) -> Datadog.ModelLabFacetValuesResponse {
        try await self.contract.v2.modelLabApi.facetValues.list(
            DatadogContracts15.V2.ModelLabApi.FacetValues.Request.ListQuery(filterProjectId: filterProjectId, facetType: facetType, facetName: facetName)
        )
    }
}
