public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public struct CustomRule: Sendable {
        package let contract: DatadogContracts.API
        package let customRuleId: String
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf {
    public func customRule(_ customRuleId: String) -> Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.CustomRule { .init(contract: contract, customRuleId: customRuleId) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Asm.Waf.CustomRule {
    public func get() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafCustomRuleResponse {
        try await self.contract.v2.remoteConfig.products.asm.waf.customRules.get(customRuleId: self.customRuleId)
    }

    public func replace(data: Datadog.ApplicationSecurityWafCustomRuleUpdateData) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafCustomRuleResponse {
        try await self.contract.v2.remoteConfig.products.asm.waf.customRules.replace(
            customRuleId: self.customRuleId,
            DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.remoteConfig.products.asm.waf.customRules.delete(customRuleId: self.customRuleId) }
}
