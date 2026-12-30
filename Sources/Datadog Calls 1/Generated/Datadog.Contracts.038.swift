import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public func account(_ accountId: String) -> Datadog.Path.V2.AgentlessScanning.Accounts.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.AwsScanOptionsResponse { try await self.contract.v2.agentlessScanning.accounts.aws.get(accountId: self.accountId) }

    public func update(data: Datadog.AwsScanOptionsUpdateData) async throws(Datadog.Failure) {
        try await self.contract.v2.agentlessScanning.accounts.aws.update(accountId: self.accountId, DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.agentlessScanning.accounts.aws.delete(accountId: self.accountId) }
}
