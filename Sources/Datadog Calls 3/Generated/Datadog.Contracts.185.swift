public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_24

extension Datadog.Path.V2.OnCall {
    public struct EscalationPolicy: Sendable {
        package let contract: DatadogContracts.API
        package let policyId: String
    }
}

extension Datadog.Path.V2.OnCall {
    public func escalationPolicy(_ policyId: String) -> Datadog.Path.V2.OnCall.EscalationPolicy { .init(contract: contract, policyId: policyId) }
}

extension Datadog.Path.V2.OnCall.EscalationPolicy {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.EscalationPolicy {
        try await self.contract.v2.onCall.escalationPolicies.get(policyId: self.policyId, DatadogContracts15.V2.OnCall.EscalationPolicies.Request.GetQuery(include: include))
    }

    public func replace(data: Datadog.EscalationPolicyUpdateRequestData, include: String? = nil) async throws(Datadog.Failure) -> Datadog.EscalationPolicy {
        try await self.contract.v2.onCall.escalationPolicies.replace(
            policyId: self.policyId,
            DatadogContracts15.V2.OnCall.EscalationPolicies.Request.ReplaceQuery(include: include),
            DatadogContracts15.V2.OnCall.EscalationPolicies.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.onCall.escalationPolicies.delete(policyId: self.policyId) }
}
