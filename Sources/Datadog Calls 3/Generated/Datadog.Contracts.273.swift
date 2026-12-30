public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public struct ExclusionFilters: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public var exclusionFilters: Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters { .init(contract: contract) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters {
    public func list() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafExclusionFiltersResponse { try await self.contract.v2.remoteConfig.products.asm.waf.exclusionFilters.list() }

    public func create(data: Datadog.ApplicationSecurityWafExclusionFilterCreateData) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafExclusionFilterResponse {
        try await self.contract.v2.remoteConfig.products.asm.waf.exclusionFilters.create(DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.ExclusionFilters.Request.Create(data: data))
    }
}
