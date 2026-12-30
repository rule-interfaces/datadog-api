public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_20

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct DefaultInboxRule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public func defaultInboxRule(_ ruleId: String) -> Datadog.Path.V2.Security.Findings.Automation.DefaultInboxRule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Security.Findings.Automation.DefaultInboxRule {
    public func get() async throws(Datadog.Failure) -> Datadog.DefaultInboxRuleResponse { try await self.contract.v2.security.findings.automation.defaultInboxRules.get(ruleId: self.ruleId) }

    public func disable() async throws(Datadog.Failure) -> Datadog.DefaultInboxRuleResponse { try await self.contract.v2.security.findings.automation.defaultInboxRules.disable(ruleId: self.ruleId) }

    public func enable() async throws(Datadog.Failure) -> Datadog.DefaultInboxRuleResponse { try await self.contract.v2.security.findings.automation.defaultInboxRules.enable(ruleId: self.ruleId) }
}
