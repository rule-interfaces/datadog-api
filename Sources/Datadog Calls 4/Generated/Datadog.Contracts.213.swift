public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public struct Knowledge: Sendable {
        package let contract: DatadogContracts.API
        package let knowledgeId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public func knowledge(_ knowledgeId: String) -> Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Knowledge { .init(contract: contract, knowledgeId: knowledgeId) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Knowledge {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityAgentSituationalKnowledgeResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.situationalKnowledge.get(knowledgeId: self.knowledgeId)
    }

    public func replace(data: Datadog.SecurityAgentSituationalKnowledgeUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityAgentSituationalKnowledgeResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.situationalKnowledge.replace(
            knowledgeId: self.knowledgeId,
            DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.securityAgent.situationalKnowledge.delete(knowledgeId: self.knowledgeId) }
}
