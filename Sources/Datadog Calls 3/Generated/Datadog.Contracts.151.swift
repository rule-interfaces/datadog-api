public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Monitor {
    public struct PolicyStep: Sendable {
        package let contract: DatadogContracts.API
        package let policyId: String
    }
}

extension Datadog.Path.V2.Monitor {
    public func policy(_ policyId: String) -> Datadog.Path.V2.Monitor.PolicyStep { .init(contract: contract, policyId: policyId) }
}

extension Datadog.Path.V2.Monitor.PolicyStep {
    public func get() async throws(Datadog.Failure) -> Datadog.MonitorConfigPolicyResponse { try await self.contract.v2.monitor.policy.get(policyId: self.policyId) }

    public func update(data: Datadog.MonitorConfigPolicyEditData) async throws(Datadog.Failure) -> Datadog.MonitorConfigPolicyResponse {
        try await self.contract.v2.monitor.policy.update(policyId: self.policyId, DatadogContracts15.V2.Monitor.Policy.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.monitor.policy.delete(policyId: self.policyId) }
}
