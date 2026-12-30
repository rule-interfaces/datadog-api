public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.Security.CodeSecurity {
    public struct IacCustomRule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.Security.CodeSecurity {
    public func iacCustomRule(_ ruleId: String) -> Datadog.Path.V2.Security.CodeSecurity.IacCustomRule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRule {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleResponse { try await self.contract.v2.security.codeSecurity.iacCustomRules.get(ruleId: self.ruleId) }

    public func update(data: Datadog.SecurityIaCCustomRuleUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleResponse {
        try await self.contract.v2.security.codeSecurity.iacCustomRules.update(ruleId: self.ruleId, DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.security.codeSecurity.iacCustomRules.delete(ruleId: self.ruleId) }
}
