public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_18

extension Datadog.Path.V2.ModelLabApi {
    public struct FacetKeys: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ModelLabApi {
    public var facetKeys: Datadog.Path.V2.ModelLabApi.FacetKeys { .init(contract: contract) }
}

extension Datadog.Path.V2.ModelLabApi.FacetKeys {
    public func list(filterProjectId: Int64) async throws(Datadog.Failure) -> Datadog.ModelLabFacetKeysResponse {
        try await self.contract.v2.modelLabApi.facetKeys.list(DatadogContracts15.V2.ModelLabApi.FacetKeys.Request.ListQuery(filterProjectId: filterProjectId))
    }
}
