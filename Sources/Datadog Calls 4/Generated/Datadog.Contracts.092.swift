public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_20

extension Datadog.Path.V2.Security.Findings.Automation {
    public struct DefaultInboxRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.Automation {
    public var defaultInboxRules: Datadog.Path.V2.Security.Findings.Automation.DefaultInboxRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Automation.DefaultInboxRules {
    public func list() async throws(Datadog.Failure) -> Datadog.DefaultInboxRulesResponse { try await self.contract.v2.security.findings.automation.defaultInboxRules.list() }
}
