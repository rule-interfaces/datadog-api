public import Datadog_Calls_1
import Datadog_Contracts_3
public import Datadog_Types_15
public import Datadog_Types_20

extension Datadog.Path.V2 {
    public struct DeploymentGate: Sendable {
        package let contract: DatadogContracts.API
        package let gateId: String
    }
}

extension Datadog.Path.V2 {
    public func deploymentGate(_ gateId: String) -> Datadog.Path.V2.DeploymentGate { .init(contract: contract, gateId: gateId) }
}

extension Datadog.Path.V2.DeploymentGate {
    public func get() async throws(Datadog.Failure) -> Datadog.DeploymentGateResponse { try await self.contract.v2.deploymentGates.get(gateId: self.gateId) }

    public func replace(data: Datadog.UpdateDeploymentGateParamsData) async throws(Datadog.Failure) -> Datadog.DeploymentGateResponse {
        try await self.contract.v2.deploymentGates.replace(gateId: self.gateId, DatadogContracts3.V2.DeploymentGates.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.deploymentGates.delete(gateId: self.gateId) }
}
