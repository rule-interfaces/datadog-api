public import Datadog_Calls_1
import Datadog_Contracts_7
public import Datadog_Types_24

extension Datadog.Path.V2.DeploymentGate {
    public struct Rule: Sendable {
        package let contract: DatadogContracts.API
        package let gateId: String
        package let id: String
    }
}

extension Datadog.Path.V2.DeploymentGate {
    public func rule(_ id: String) -> Datadog.Path.V2.DeploymentGate.Rule { .init(contract: contract, gateId: gateId, id: id) }
}

extension Datadog.Path.V2.DeploymentGate.Rule {
    public func get() async throws(Datadog.Failure) -> Datadog.DeploymentRuleResponse { try await self.contract.v2.deploymentGates.rules.get(gateId: self.gateId, id: self.id) }

    public func replace(data: Datadog.UpdateDeploymentRuleParamsData) async throws(Datadog.Failure) -> Datadog.DeploymentRuleResponse {
        try await self.contract.v2.deploymentGates.rules.replace(gateId: self.gateId, id: self.id, DatadogContracts7.V2.DeploymentGates.Rules.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.deploymentGates.rules.delete(gateId: self.gateId, id: self.id) }
}
