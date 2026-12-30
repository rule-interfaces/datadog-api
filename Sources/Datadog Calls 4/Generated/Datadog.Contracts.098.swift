public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_12
public import Datadog_Types_5

extension Datadog.Path.V2.Security.Findings.Automation.MuteRules {
    public struct Reorder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation.MuteRules {
    public var reorder: Datadog.Path.V2.Security.Findings.Automation.MuteRules.Reorder { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.MuteRules.Reorder {
    public func callAsFunction(data: [Datadog.MuteRuleReorderItem]) async throws(Datadog.Failure) -> Datadog.MuteRuleReorderResponse {
        try await self.contract.v2.security.findings.automation.muteRules.reorder(DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Reorder.RequestValues.CallAsFunction(data: data))
    }
}
