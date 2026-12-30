public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy {
    public var rules: Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules {
    public func create(data: Datadog.SecurityAgentOutreachRulesUpdateRequestData) async throws(Datadog.Failure) -> Datadog.SecurityAgentOutreachPolicyResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.outreachPolicy.rules.create(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules.Request.Create(data: data))
    }
}
