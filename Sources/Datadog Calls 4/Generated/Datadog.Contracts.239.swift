public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_7

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public struct Convert: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public var convert: Datadog.Path.V2.SecurityMonitoring.Rule.Convert { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule.Convert {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleConvertResponse { try await self.contract.v2.securityMonitoring.rules.convert.get(ruleId: self.ruleId) }
}
