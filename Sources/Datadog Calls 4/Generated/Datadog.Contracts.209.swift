public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy {
    public struct AllowedDomain: Sendable {
        package let contract: DatadogContracts.API
        package let domain: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy {
    public func allowedDomain(_ domain: String) -> Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomain { .init(contract: contract, domain: domain) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomain {
    public func delete() async throws(Datadog.Failure) -> Datadog.SecurityAgentOutreachPolicyResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.outreachPolicy.allowedDomains.delete(domain: self.domain)
    }
}
