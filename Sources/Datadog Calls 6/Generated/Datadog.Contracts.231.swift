public import Datadog_Calls_1
import Datadog_Contracts_23

extension Datadog.Path.V1 {
    public struct Notebook: Sendable {
        package let contract: DatadogContracts.API
        package let notebookId: Int64
    }
}

extension Datadog.Path.V1 {
    public func notebook(_ notebookId: Int64) -> Datadog.Path.V1.Notebook { .init(contract: contract, notebookId: notebookId) }
}

extension Datadog.Path.V1.Notebook {
    public func get() async throws(Datadog.Failure) -> Datadog.NotebookResponse { try await self.contract.v1.notebooks.get(notebookId: self.notebookId) }

    public func replace(data: Datadog.NotebookUpdateData) async throws(Datadog.Failure) -> Datadog.NotebookResponse {
        try await self.contract.v1.notebooks.replace(notebookId: self.notebookId, DatadogContracts23.V1.Notebooks.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v1.notebooks.delete(notebookId: self.notebookId) }
}
