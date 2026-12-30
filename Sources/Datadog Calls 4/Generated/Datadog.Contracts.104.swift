public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_20
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct DueDateRule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public func dueDateRule(_ ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Security.Findings.Automation.DueDateRule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Security.Findings.Automation.DueDateRule {
    public func get() async throws(Datadog.Failure) -> Datadog.DueDateRuleResponse { try await self.contract.v2.security.findings.automation.dueDateRules.get(ruleId: self.ruleId) }

    public func replace(data: Datadog.DueDateRuleDataUpdate) async throws(Datadog.Failure) -> Datadog.DueDateRuleResponse {
        try await self.contract.v2.security.findings.automation.dueDateRules.replace(ruleId: self.ruleId, DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.security.findings.automation.dueDateRules.delete(ruleId: self.ruleId) }
}
