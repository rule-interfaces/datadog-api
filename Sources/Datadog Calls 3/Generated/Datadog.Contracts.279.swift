public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.RemoteConfig.Products.Cws {
    public struct AgentRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Cws {
    public var agentRules: Datadog.Path.V2.RemoteConfig.Products.Cws.AgentRules { .init(contract: contract) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Cws.AgentRules {
    public func list(policyId: String? = nil) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentRulesListResponse {
        try await self.contract.v2.remoteConfig.products.cws.agentRules.list(DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.ListQuery(policyId: policyId))
    }

    public func create(data: Datadog.CloudWorkloadSecurityAgentRuleCreateData) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentRuleResponse {
        try await self.contract.v2.remoteConfig.products.cws.agentRules.create(DatadogContracts17.V2.RemoteConfig.Products.Cws.AgentRules.Request.Create(data: data))
    }
}
