public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_23
public import Datadog_Types_7

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public struct Convert: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public var convert: Datadog.Path.V2.SecurityMonitoring.Rules.Convert { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Convert {
    public func callAsFunction(_ request: Datadog.SecurityMonitoringRuleConvertPayload) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleConvertResponse {
        try await self.contract.v2.securityMonitoring.rules.convert(request)
    }
}
