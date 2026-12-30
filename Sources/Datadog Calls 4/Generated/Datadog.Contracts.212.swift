public import Datadog_Calls_1
import Datadog_Contracts_25
public import Datadog_Contracts_3
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public struct Investigation: Sendable {
        package let contract: DatadogContracts.API
        package let investigationId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent {
    public func investigation(_ investigationId: String) -> Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Investigation { .init(contract: contract, investigationId: investigationId) }
}

extension Datadog.Path.V2.SecurityMonitoring.SecurityAgent.Investigation {
    public func get(
        fieldsInvestigations: Datadog.Joined<DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.GetQuery.FieldsInvestigations>? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityAgentInvestigationResponse {
        try await self.contract.v2.securityMonitoring.securityAgent.investigations.get(
            investigationId: self.investigationId,
            DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.GetQuery(fieldsInvestigations: fieldsInvestigations)
        ).body
    }

    public func getReply(
        fieldsInvestigations: Datadog.Joined<DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.GetQuery.FieldsInvestigations>? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.GetHeaders, Datadog.SecurityAgentInvestigationResponse> {
        try await self.contract.v2.securityMonitoring.securityAgent.investigations.get(
            investigationId: self.investigationId,
            DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.GetQuery(fieldsInvestigations: fieldsInvestigations)
        )
    }
}
