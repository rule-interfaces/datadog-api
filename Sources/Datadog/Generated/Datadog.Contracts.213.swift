public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_20

extension Datadog.Path.V2.Workflow {
    public struct Instance: Sendable {
        package let contract: DatadogContracts.API
        package let workflowId: String
        package let instanceId: String
    }
}

extension Datadog.Path.V2.Workflow {
    public func instance(_ instanceId: String) -> Datadog.Path.V2.Workflow.Instance { .init(contract: contract, workflowId: workflowId, instanceId: instanceId) }
}

extension Datadog.Path.V2.Workflow.Instance {
    public func get() async throws(Datadog.Failure) -> Datadog.WorklflowGetInstanceResponse {
        try await self.contract.v2.workflows.instances.get(workflowId: self.workflowId, instanceId: self.instanceId)
    }
}
