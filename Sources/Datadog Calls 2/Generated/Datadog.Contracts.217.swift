public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_12
public import Datadog_Types_18

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public struct WorkflowsWebhookHandles: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public var workflowsWebhookHandles: Datadog.Path.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles {
    public func list(name: String? = nil) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsWorkflowsWebhookHandlesResponse {
        try await self.contract.v2.integration.msTeams.configuration.workflowsWebhookHandles.list(
            DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request.ListQuery(name: name)
        )
    }

    public func create(data: Datadog.MicrosoftTeamsWorkflowsWebhookHandleRequestData) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponse {
        try await self.contract.v2.integration.msTeams.configuration.workflowsWebhookHandles.create(
            DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request.Create(data: data)
        )
    }
}
