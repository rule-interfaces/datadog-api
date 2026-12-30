public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct DueDateRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public var dueDateRules: Datadog.Path.V2.Security.Findings.Automation.DueDateRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.DueDateRules {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.DueDateRulesResponse {
        try await self.contract.v2.security.findings.automation.dueDateRules.list(
            DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }

    public func create(data: Datadog.DueDateRuleDataCreate) async throws(Datadog.Failure) -> Datadog.DueDateRuleResponse {
        try await self.contract.v2.security.findings.automation.dueDateRules.create(DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Request.Create(data: data))
    }
}
