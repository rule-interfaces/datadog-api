public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_20
public import Datadog_Types_9

extension Datadog.Path.V2.Workflow {
    public struct Instances: Sendable {
        package let contract: DatadogContracts.API
        package let workflowId: String
    }
}

extension Datadog.Path.V2.Workflow {
    public var instances: Datadog.Path.V2.Workflow.Instances { .init(contract: contract, workflowId: workflowId) }
}

extension Datadog.Path.V2.Workflow.Instances {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.WorkflowListInstancesResponse {
        try await self.contract.v2.workflows.instances.list(workflowId: self.workflowId, DatadogContracts13.V2.Workflows.Instances.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber))
    }

    public func create(meta: Datadog.WorkflowInstanceCreateMeta? = nil) async throws(Datadog.Failure) -> Datadog.WorkflowInstanceCreateResponse {
        try await self.contract.v2.workflows.instances.create(workflowId: self.workflowId, DatadogContracts13.V2.Workflows.Instances.Request.Create(meta: meta))
    }
}
