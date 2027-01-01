import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9

extension Datadog.Path.V2.AgentlessScanning.Ondemand {
    public struct Aws: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AgentlessScanning.Ondemand {
    public var aws: Datadog.Path.V2.AgentlessScanning.Ondemand.Aws { .init(contract: contract) }
}

extension Datadog.Path.V2.AgentlessScanning.Ondemand.Aws {
    public func list() async throws(Datadog.Failure) -> Datadog.AwsOnDemandListResponse { try await self.contract.v2.agentlessScanning.ondemand.aws.list() }

    public func create(data: Datadog.AwsOnDemandCreateData) async throws(Datadog.Failure) -> Datadog.AwsOnDemandResponse {
        try await self.contract.v2.agentlessScanning.ondemand.aws.create(DatadogContracts1.V2.AgentlessScanning.Ondemand.Aws.Request.Create(data: data))
    }
}
