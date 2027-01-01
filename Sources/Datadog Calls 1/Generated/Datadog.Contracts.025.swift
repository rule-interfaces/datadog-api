import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Actions {
    public struct ExecutionPolicy: Sendable {
        package let contract: DatadogContracts.API
        package let policyId: String
    }
}

extension Datadog.Path.V2.Actions {
    public func executionPolicy(_ policyId: String) -> Datadog.Path.V2.Actions.ExecutionPolicy { .init(contract: contract, policyId: policyId) }
}

extension Datadog.Path.V2.Actions.ExecutionPolicy {
    public func get() async throws(Datadog.Failure) -> Datadog.ExecutionPolicyResponse { try await self.contract.v2.actions.executionPolicies.get(policyId: self.policyId) }

    public func replace(data: Datadog.ExecutionPolicyUpdateRequestData) async throws(Datadog.Failure) -> Datadog.ExecutionPolicyResponse {
        try await self.contract.v2.actions.executionPolicies.replace(policyId: self.policyId, DatadogContracts1.V2.Actions.ExecutionPolicies.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.actions.executionPolicies.delete(policyId: self.policyId) }
}
