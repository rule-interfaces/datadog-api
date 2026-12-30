public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_22
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct SeverityModifierRule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public func severityModifierRule(_ ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Security.Findings.Automation.SeverityModifierRule {
        .init(contract: contract, ruleId: ruleId)
    }
}

extension Datadog.Path.V2.Security.Findings.Automation.SeverityModifierRule {
    public func get() async throws(Datadog.Failure) -> Datadog.SeverityModifierRuleResponse { try await self.contract.v2.security.findings.automation.severityModifierRules.get(ruleId: self.ruleId) }

    public func replace(data: Datadog.SeverityModifierRuleDataUpdate) async throws(Datadog.Failure) -> Datadog.SeverityModifierRuleResponse {
        try await self.contract.v2.security.findings.automation.severityModifierRules.replace(
            ruleId: self.ruleId,
            DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.security.findings.automation.severityModifierRules.delete(ruleId: self.ruleId) }
}
