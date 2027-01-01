import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public struct Gcp: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public var gcp: Datadog.Path.V2.AgentlessScanning.Accounts.Gcp { .init(contract: contract) }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts.Gcp {
    public func list() async throws(Datadog.Failure) -> Datadog.GcpScanOptionsArray { try await self.contract.v2.agentlessScanning.accounts.gcp.list() }

    public func create(data: Datadog.GcpScanOptionsData? = nil) async throws(Datadog.Failure) -> Datadog.GcpScanOptions {
        try await self.contract.v2.agentlessScanning.accounts.gcp.create(DatadogContracts1.V2.AgentlessScanning.Accounts.Gcp.Request.Create(data: data))
    }
}
