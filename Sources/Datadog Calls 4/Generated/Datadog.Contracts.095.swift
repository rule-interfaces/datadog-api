public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_17
public import Datadog_Types_21

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct InboxRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public var inboxRules: Datadog.Path.V2.Security.Findings.Automation.InboxRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.InboxRules {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.InboxRulesResponse {
        try await self.contract.v2.security.findings.automation.inboxRules.list(
            DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }

    public func create(data: Datadog.InboxRuleDataCreate) async throws(Datadog.Failure) -> Datadog.InboxRuleResponse {
        try await self.contract.v2.security.findings.automation.inboxRules.create(DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Request.Create(data: data))
    }
}
