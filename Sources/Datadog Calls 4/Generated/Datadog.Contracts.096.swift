public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_11
public import Datadog_Types_4

extension Datadog.Path.V2.Security.Findings.Automation.InboxRules {
    public struct Reorder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation.InboxRules {
    public var reorder: Datadog.Path.V2.Security.Findings.Automation.InboxRules.Reorder { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.InboxRules.Reorder {
    public func callAsFunction(data: [Datadog.InboxRuleReorderItem]) async throws(Datadog.Failure) -> Datadog.InboxRuleReorderResponse {
        try await self.contract.v2.security.findings.automation.inboxRules.reorder(DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Reorder.RequestValues.CallAsFunction(data: data))
    }
}
