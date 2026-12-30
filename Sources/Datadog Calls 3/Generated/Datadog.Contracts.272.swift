public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public struct CustomRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public var customRules: Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.CustomRules { .init(contract: contract) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.CustomRules {
    public func list() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafCustomRuleListResponse { try await self.contract.v2.remoteConfig.products.asm.waf.customRules.list() }

    public func create(data: Datadog.ApplicationSecurityWafCustomRuleCreateData) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafCustomRuleResponse {
        try await self.contract.v2.remoteConfig.products.asm.waf.customRules.create(DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Request.Create(data: data))
    }
}
