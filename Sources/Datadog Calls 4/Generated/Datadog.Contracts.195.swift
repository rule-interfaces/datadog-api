public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_7

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public struct Test: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public var test: Datadog.Path.V2.SecurityMonitoring.Rules.Test { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Test {
    public func callAsFunction(
        rule: Datadog.SecurityMonitoringStandardRuleTestPayload? = nil,
        ruleQueryPayloads: [Datadog.SecurityMonitoringRuleQueryPayload]? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleTestResponse {
        try await self.contract.v2.securityMonitoring.rules.test(DatadogContracts2.V2.SecurityMonitoring.Rules.Test.RequestValues.CallAsFunction(rule: rule, ruleQueryPayloads: ruleQueryPayloads))
    }
}
