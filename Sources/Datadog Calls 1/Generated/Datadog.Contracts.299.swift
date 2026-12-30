import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_20

extension Datadog.Path.V2.Dora {
    public struct Deployments: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dora {
    public var deployments: Datadog.Path.V2.Dora.Deployments { .init(contract: contract) }
}

extension Datadog.Path.V2.Dora.Deployments {
    public func create(data: Datadog.DORAListDeploymentsRequestData) async throws(Datadog.Failure) -> Datadog.DORADeploymentsListResponse {
        try await self.contract.v2.dora.deployments.create(DatadogContracts7.V2.Dora.Deployments.Request.Create(data: data))
    }

    public func update(data: Datadog.DORADeploymentPatchByVersionRequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.dora.deployments.update(DatadogContracts7.V2.Dora.Deployments.Request.UpdateRequest(data: data))
    }
}
