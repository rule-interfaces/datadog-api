import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public struct Project: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public func project(_ projectId: String) -> Datadog.Path.V2.AgentlessScanning.Accounts.Project { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts.Project {
    public func get() async throws(Datadog.Failure) -> Datadog.GcpScanOptions { try await self.contract.v2.agentlessScanning.accounts.gcp.get(projectId: self.projectId) }

    public func update(data: Datadog.GcpScanOptionsInputUpdateData? = nil) async throws(Datadog.Failure) -> Datadog.GcpScanOptions {
        try await self.contract.v2.agentlessScanning.accounts.gcp.update(projectId: self.projectId, DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.agentlessScanning.accounts.gcp.delete(projectId: self.projectId) }
}
