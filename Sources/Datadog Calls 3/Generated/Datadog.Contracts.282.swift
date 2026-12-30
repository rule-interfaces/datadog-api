public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.RemoteConfig.Products.Cws {
    public struct AgentRule: Sendable {
        package let contract: DatadogContracts.API
        package let agentRuleId: String
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Cws {
    public func agentRule(_ agentRuleId: String) -> Datadog.Path.V2.RemoteConfig.Products.Cws.AgentRule { .init(contract: contract, agentRuleId: agentRuleId) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Cws.AgentRule {
    public func get(policyId: String? = nil) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentRuleResponse {
        try await self.contract.v2.remoteConfig.products.cws.agentRules.get(
            agentRuleId: self.agentRuleId,
            DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.GetQuery(policyId: policyId)
        )
    }

    public func update(data: Datadog.CloudWorkloadSecurityAgentRuleUpdateData, policyId: String? = nil) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentRuleResponse {
        try await self.contract.v2.remoteConfig.products.cws.agentRules.update(
            agentRuleId: self.agentRuleId,
            DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.UpdateQuery(policyId: policyId),
            DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.Update(data: data)
        )
    }

    public func delete(policyId: String? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.remoteConfig.products.cws.agentRules.delete(
            agentRuleId: self.agentRuleId,
            DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.DeleteQuery(policyId: policyId)
        )
    }
}
