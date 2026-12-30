public import Datadog_Calls_1
import Datadog_Contracts_21

extension Datadog.Path.V2 {
    public struct Workflow: Sendable {
        package let contract: DatadogContracts.API
        package let workflowId: String
    }
}

extension Datadog.Path.V2 {
    public func workflow(_ workflowId: String) -> Datadog.Path.V2.Workflow { .init(contract: contract, workflowId: workflowId) }
}

extension Datadog.Path.V2.Workflow {
    public func get() async throws(Datadog.Failure) -> Datadog.GetWorkflowResponse { try await self.contract.v2.workflows.get(workflowId: self.workflowId) }

    public func update(data: Datadog.WorkflowDataUpdate) async throws(Datadog.Failure) -> Datadog.UpdateWorkflowResponse {
        try await self.contract.v2.workflows.update(workflowId: self.workflowId, DatadogContracts21.V2.Workflows.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.workflows.delete(workflowId: self.workflowId) }
}
