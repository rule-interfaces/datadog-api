public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public struct ExclusionFilter: Sendable {
        package let contract: DatadogContracts.API
        package let exclusionFilterId: String
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public func exclusionFilter(_ exclusionFilterId: String) -> Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilter { .init(contract: contract, exclusionFilterId: exclusionFilterId) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilter {
    public func get() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafExclusionFilterResponse {
        try await self.contract.v2.remoteConfig.products.asm.waf.exclusionFilters.get(exclusionFilterId: self.exclusionFilterId)
    }

    public func replace(data: Datadog.ApplicationSecurityWafExclusionFilterUpdateData) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafExclusionFilterResponse {
        try await self.contract.v2.remoteConfig.products.asm.waf.exclusionFilters.replace(
            exclusionFilterId: self.exclusionFilterId,
            DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.remoteConfig.products.asm.waf.exclusionFilters.delete(exclusionFilterId: self.exclusionFilterId) }
}
