public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_7

extension Datadog.Path.V2.Security.Findings.Automation.SeverityModifierRules {
    public struct Reorder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation.SeverityModifierRules {
    public var reorder: Datadog.Path.V2.Security.Findings.Automation.SeverityModifierRules.Reorder { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.SeverityModifierRules.Reorder {
    public func callAsFunction(data: [Datadog.SeverityModifierRuleReorderItem]) async throws(Datadog.Failure) -> Datadog.SeverityModifierRuleReorderResponse {
        try await self.contract.v2.security.findings.automation.severityModifierRules.reorder(
            DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Reorder.RequestValues.CallAsFunction(data: data)
        )
    }
}
