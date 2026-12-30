public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_10
public import Datadog_Types_2

extension Datadog.Path.V2.Security.Findings.Automation.DueDateRules {
    public struct Reorder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation.DueDateRules {
    public var reorder: Datadog.Path.V2.Security.Findings.Automation.DueDateRules.Reorder { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.DueDateRules.Reorder {
    public func callAsFunction(data: [Datadog.DueDateRuleReorderItem]) async throws(Datadog.Failure) -> Datadog.DueDateRuleReorderResponse {
        try await self.contract.v2.security.findings.automation.dueDateRules.reorder(DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Reorder.RequestValues.CallAsFunction(data: data))
    }
}
