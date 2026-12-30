public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_18
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct MuteRule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public func muteRule(_ ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Security.Findings.Automation.MuteRule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Security.Findings.Automation.MuteRule {
    public func get() async throws(Datadog.Failure) -> Datadog.MuteRuleResponse { try await self.contract.v2.security.findings.automation.muteRules.get(ruleId: self.ruleId) }

    public func replace(data: Datadog.MuteRuleDataUpdate) async throws(Datadog.Failure) -> Datadog.MuteRuleResponse {
        try await self.contract.v2.security.findings.automation.muteRules.replace(ruleId: self.ruleId, DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.security.findings.automation.muteRules.delete(ruleId: self.ruleId) }
}
