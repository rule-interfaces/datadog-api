public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy {
    public struct AllowedDomains: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy {
    public var allowedDomains: Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains {
    public func create(data: Datadog.SecurityAgentOutreachDomainAddRequestData) async throws(Datadog.Failure) -> Datadog.SecurityAgentOutreachPolicyResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.outreachPolicy.allowedDomains.create(
            DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Request.Create(data: data)
        )
    }
}
