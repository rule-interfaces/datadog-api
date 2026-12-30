public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_21

extension Datadog.Path.V2.ModelLabApi {
    public struct ProjectFacetValues: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ModelLabApi {
    public var projectFacetValues: Datadog.Path.V2.ModelLabApi.ProjectFacetValues { .init(contract: contract) }
}

extension Datadog.Path.V2.ModelLabApi.ProjectFacetValues {
    public func list(facetName: String) async throws(Datadog.Failure) -> Datadog.ModelLabFacetValuesResponse {
        try await self.contract.v2.modelLabApi.projectFacetValues.list(DatadogContracts15.V2.ModelLabApi.ProjectFacetValues.Request.ListQuery(facetName: facetName))
    }
}
