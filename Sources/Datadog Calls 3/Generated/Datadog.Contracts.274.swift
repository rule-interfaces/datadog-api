public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public struct Policies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public var policies: Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.Policies { .init(contract: contract) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.Policies {
    public func list(filterEnv: String? = nil, filterService: String? = nil) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityPolicyListResponse {
        try await self.contract.v2.remoteConfig.products.asm.waf.policies.list(
            DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request.ListQuery(filterEnv: filterEnv, filterService: filterService)
        )
    }

    public func create(data: Datadog.ApplicationSecurityPolicyCreateData) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityPolicyResponse {
        try await self.contract.v2.remoteConfig.products.asm.waf.policies.create(DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request.Create(data: data))
    }
}
