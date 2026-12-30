public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_15

extension Datadog.Path.V2.Workflow.Instance {
    public struct Cancel: Sendable {
        package let contract: DatadogContracts.API
        package let workflowId: String
        package let instanceId: String
    }
}

extension Datadog.Path.V2.Workflow.Instance {
    public var cancel: Datadog.Path.V2.Workflow.Instance.Cancel { .init(contract: contract, workflowId: workflowId, instanceId: instanceId) }
}

extension Datadog.Path.V2.Workflow.Instance.Cancel {
    public func replace() async throws(Datadog.Failure) -> Datadog.WorklflowCancelInstanceResponse {
        try await self.contract.v2.workflows.instances.cancel.replace(workflowId: self.workflowId, instanceId: self.instanceId)
    }
}
