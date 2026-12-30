public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRule {
    public struct Publish: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRule {
    public var publish: Datadog.Path.V2.Security.CodeSecurity.IacCustomRule.Publish { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRule.Publish {
    public func update(data: Datadog.SecurityIaCCustomRulePublishData) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleResponse {
        try await self.contract.v2.security.codeSecurity.iacCustomRules.publish.update(
            ruleId: self.ruleId,
            DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Publish.Request.Update(data: data)
        )
    }
}
