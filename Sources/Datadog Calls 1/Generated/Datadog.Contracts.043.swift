import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.AgentlessScanning.Ondemand {
    public struct Task: Sendable {
        package let contract: DatadogContracts.API
        package let taskId: String
    }
}

extension Datadog.Path.V2.AgentlessScanning.Ondemand {
    public func task(_ taskId: String) -> Datadog.Path.V2.AgentlessScanning.Ondemand.Task { .init(contract: contract, taskId: taskId) }
}

extension Datadog.Path.V2.AgentlessScanning.Ondemand.Task {
    public func get() async throws(Datadog.Failure) -> Datadog.AwsOnDemandResponse { try await self.contract.v2.agentlessScanning.ondemand.aws.get(taskId: self.taskId) }
}
