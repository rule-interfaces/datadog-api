public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_17
public import Datadog_Types_23

extension Datadog.Path.V2.Fleet {
    public struct Deployment: Sendable {
        package let contract: DatadogContracts.API
        package let deploymentId: String
    }
}

extension Datadog.Path.V2.Fleet {
    public func deployment(_ deploymentId: String) -> Datadog.Path.V2.Fleet.Deployment { .init(contract: contract, deploymentId: deploymentId) }
}

extension Datadog.Path.V2.Fleet.Deployment {
    public func get() async throws(Datadog.Failure) -> Datadog.FleetDeploymentV2DetailResponse { try await self.contract.v2.fleet.deployments.get(deploymentId: self.deploymentId) }

    public func cancel() async throws(Datadog.Failure) -> Datadog.FleetDeploymentV2CancelResponse { try await self.contract.v2.fleet.deployments.cancel(deploymentId: self.deploymentId) }
}
