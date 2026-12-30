import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public struct Aws: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts {
    public var aws: Datadog.Path.V2.AgentlessScanning.Accounts.Aws { .init(contract: contract) }
}

extension Datadog.Path.V2.AgentlessScanning.Accounts.Aws {
    public func list() async throws(Datadog.Failure) -> Datadog.AwsScanOptionsListResponse { try await self.contract.v2.agentlessScanning.accounts.aws.list() }

    public func create(data: Datadog.AwsScanOptionsCreateData) async throws(Datadog.Failure) -> Datadog.AwsScanOptionsResponse {
        try await self.contract.v2.agentlessScanning.accounts.aws.create(DatadogContracts3.V2.AgentlessScanning.Accounts.Aws.Request.Create(data: data))
    }
}
