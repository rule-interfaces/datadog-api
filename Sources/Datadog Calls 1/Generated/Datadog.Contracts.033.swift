import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public struct Azure: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public var azure: Datadog.Path.V2.AgentlessScanning.Accounts.Azure { .init(contract: contract) }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts.Azure {
    public func list() async throws(Datadog.Failure) -> Datadog.AzureScanOptionsArray { try await self.contract.v2.agentlessScanning.accounts.azure.list() }

    public func create(data: Datadog.AzureScanOptionsData? = nil) async throws(Datadog.Failure) -> Datadog.AzureScanOptions {
        try await self.contract.v2.agentlessScanning.accounts.azure.create(DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.Request.Create(data: data))
    }
}
