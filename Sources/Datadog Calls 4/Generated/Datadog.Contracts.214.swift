public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public struct Skill: Sendable {
        package let contract: DatadogContracts.API
        package let knowledgeId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public func skill(_ knowledgeId: String) -> Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Skill { .init(contract: contract, knowledgeId: knowledgeId) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Skill {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityAgentSkillResponse { try await self.contract.v2.securityMonitoring.securityAgent.skills.get(knowledgeId: self.knowledgeId) }

    public func replace(data: Datadog.SecurityAgentSkillUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityAgentSkillResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.skills.replace(
            knowledgeId: self.knowledgeId,
            DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.securityAgent.skills.delete(knowledgeId: self.knowledgeId) }
}
