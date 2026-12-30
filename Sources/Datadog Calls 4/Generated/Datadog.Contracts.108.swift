public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_19
public import Datadog_Types_22
public import IETF_RFC_9562

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct TicketCreationRule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public func ticketCreationRule(_ ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Security.Findings.Automation.TicketCreationRule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Security.Findings.Automation.TicketCreationRule {
    public func get() async throws(Datadog.Failure) -> Datadog.TicketCreationRuleResponse { try await self.contract.v2.security.findings.automation.ticketCreationRules.get(ruleId: self.ruleId) }

    public func replace(data: Datadog.TicketCreationRuleDataUpdate) async throws(Datadog.Failure) -> Datadog.TicketCreationRuleResponse {
        try await self.contract.v2.security.findings.automation.ticketCreationRules.replace(
            ruleId: self.ruleId,
            DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.security.findings.automation.ticketCreationRules.delete(ruleId: self.ruleId) }
}
