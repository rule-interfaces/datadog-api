import Datadog_Contracts_3
public import Datadog_Types

extension Datadog.Path.V2.Dora.Deployment {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let deploymentId: String
    }
}

extension Datadog.Path.V2.Dora.Deployment {
    public func callAsFunction(_ deploymentId: String) -> Datadog.Path.V2.Dora.Deployment.Item { .init(contract: contract, deploymentId: deploymentId) }
}

extension Datadog.Path.V2.Dora.Deployment.Item {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.dora.deployment.delete(deploymentId: self.deploymentId) }
}
