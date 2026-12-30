public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public struct GlobalKnowledge: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public var globalKnowledge: Datadog.Path.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityAgentGlobalKnowledgeResponse { try await self.contract.v2.securityMonitoring.securityAgent.globalKnowledge.get() }

    public func replace(data: Datadog.SecurityAgentGlobalKnowledgeUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityAgentGlobalKnowledgeResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.globalKnowledge.replace(DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Request.Replace(data: data))
    }
}
