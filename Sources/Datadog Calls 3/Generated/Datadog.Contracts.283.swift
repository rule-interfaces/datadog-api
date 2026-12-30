public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_10
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.RemoteConfig.Products.Cws {
    public struct PolicyStep: Sendable {
        package let contract: DatadogContracts.API
        package let policyId: String
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Cws {
    public func policy(_ policyId: String) -> Datadog.Path.V2.RemoteConfig.Products.Cws.PolicyStep { .init(contract: contract, policyId: policyId) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Cws.PolicyStep {
    public func get() async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentPolicyResponse { try await self.contract.v2.remoteConfig.products.cws.policy.get(policyId: self.policyId) }

    public func update(data: Datadog.CloudWorkloadSecurityAgentPolicyUpdateData) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentPolicyResponse {
        try await self.contract.v2.remoteConfig.products.cws.policy.update(policyId: self.policyId, DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { _ = try await self.contract.v2.remoteConfig.products.cws.policy.delete(policyId: self.policyId) }

    public func deleteReply() async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v2.remoteConfig.products.cws.policy.delete(policyId: self.policyId)
    }
}
