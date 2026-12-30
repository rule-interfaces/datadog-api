public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public struct OutreachPolicy: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public var outreachPolicy: Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityAgentOutreachPolicyResponse { try await self.contract.v2.securityMonitoring.securityAgent.outreachPolicy.get() }

    public func replace(data: Datadog.SecurityAgentOutreachModeUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityAgentOutreachModeResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.outreachPolicy.replace(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Request.Replace(data: data))
    }
}
