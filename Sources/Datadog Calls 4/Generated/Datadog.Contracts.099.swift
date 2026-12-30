public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct SeverityModifierRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public var severityModifierRules: Datadog.Path.V2.Security.Findings.Automation.SeverityModifierRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.SeverityModifierRules {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SeverityModifierRulesResponse {
        try await self.contract.v2.security.findings.automation.severityModifierRules.list(
            DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }

    public func create(data: Datadog.SeverityModifierRuleDataCreate) async throws(Datadog.Failure) -> Datadog.SeverityModifierRuleResponse {
        try await self.contract.v2.security.findings.automation.severityModifierRules.create(DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Request.Create(data: data))
    }
}
