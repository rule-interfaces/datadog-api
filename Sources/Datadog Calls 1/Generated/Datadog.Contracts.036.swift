import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public struct Subscription: Sendable {
        package let contract: DatadogContracts.API
        package let subscriptionId: String
    }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public func subscription(_ subscriptionId: String) -> Datadog.Path.V2.AgentlessScanning.Accounts.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts.Subscription {
    public func get() async throws(Datadog.Failure) -> Datadog.AzureScanOptions { try await self.contract.v2.agentlessScanning.accounts.azure.get(subscriptionId: self.subscriptionId) }

    public func update(data: Datadog.AzureScanOptionsInputUpdateData? = nil) async throws(Datadog.Failure) -> Datadog.AzureScanOptions {
        try await self.contract.v2.agentlessScanning.accounts.azure.update(subscriptionId: self.subscriptionId, DatadogContracts1.V2.AgentlessScanning.Accounts.Azure.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.agentlessScanning.accounts.azure.delete(subscriptionId: self.subscriptionId) }
}
