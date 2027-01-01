import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20

extension Datadog.Path.V2.Fleet.Deployments {
    public struct Upgrade: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Fleet.Deployments {
    public var upgrade: Datadog.Path.V2.Fleet.Deployments.Upgrade { .init(contract: contract) }
}

extension Datadog.Path.V2.Fleet.Deployments.Upgrade {
    public func callAsFunction(data: Datadog.FleetDeploymentPackageUpgradeV2Create) async throws(Datadog.Failure) -> Datadog.FleetDeploymentV2CreateResponse {
        try await self.contract.v2.fleet.deployments.upgrade(DatadogContracts4.V2.Fleet.Deployments.Upgrade.RequestValues.CallAsFunction(data: data))
    }
}
