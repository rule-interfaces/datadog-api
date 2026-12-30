public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct MuteRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public var muteRules: Datadog.Path.V2.Security.Findings.Automation.MuteRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.MuteRules {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.MuteRulesResponse {
        try await self.contract.v2.security.findings.automation.muteRules.list(
            DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }

    public func create(data: Datadog.MuteRuleDataCreate) async throws(Datadog.Failure) -> Datadog.MuteRuleResponse {
        try await self.contract.v2.security.findings.automation.muteRules.create(DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Request.Create(data: data))
    }
}
