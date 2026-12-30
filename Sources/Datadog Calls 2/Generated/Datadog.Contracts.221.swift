public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_12
public import Datadog_Types_18

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public struct WorkflowsWebhookHandle: Sendable {
        package let contract: DatadogContracts.API
        package let handleId: String
    }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public func workflowsWebhookHandle(_ handleId: String) -> Datadog.Path.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandle { .init(contract: contract, handleId: handleId) }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandle {
    public func get() async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponse {
        try await self.contract.v2.integration.msTeams.configuration.workflowsWebhookHandles.get(handleId: self.handleId)
    }

    public func update(data: Datadog.MicrosoftTeamsUpdateWorkflowsWebhookHandleRequestData) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponse {
        try await self.contract.v2.integration.msTeams.configuration.workflowsWebhookHandles.update(
            handleId: self.handleId,
            DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.msTeams.configuration.workflowsWebhookHandles.delete(handleId: self.handleId) }
}
