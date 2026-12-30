public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public struct Policy: Sendable {
        package let contract: DatadogContracts.API
        package let policyId: String
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public func policy(_ policyId: String) -> Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.Policy { .init(contract: contract, policyId: policyId) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.Policy {
    public func get() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityPolicyResponse { try await self.contract.v2.remoteConfig.products.asm.waf.policies.get(policyId: self.policyId) }

    public func replace(data: Datadog.ApplicationSecurityPolicyUpdateData) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityPolicyResponse {
        try await self.contract.v2.remoteConfig.products.asm.waf.policies.replace(policyId: self.policyId, DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.remoteConfig.products.asm.waf.policies.delete(policyId: self.policyId) }
}
