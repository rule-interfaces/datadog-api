import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Dora.Deployments {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let deploymentId: String
    }
}

extension Datadog.Path.V2.Dora.Deployments {
    public func callAsFunction(_ deploymentId: String) -> Datadog.Path.V2.Dora.Deployments.Item { .init(contract: contract, deploymentId: deploymentId) }
}

extension Datadog.Path.V2.Dora.Deployments.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.DORADeploymentFetchResponse { try await self.contract.v2.dora.deployments.get(deploymentId: self.deploymentId) }

    public func update(data: Datadog.DORADeploymentPatchRequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.dora.deployments.update(deploymentId: self.deploymentId, DatadogContracts7.V2.Dora.Deployments.Request.UpdateDeploymentId(data: data))
    }
}
