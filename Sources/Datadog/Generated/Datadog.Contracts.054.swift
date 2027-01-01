public import Datadog_Calls_1
import Datadog_Contracts_3
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.DeploymentGate {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
        package let gateId: String
    }
}

extension Datadog.Path.V2.DeploymentGate {
    public var rules: Datadog.Path.V2.DeploymentGate.Rules { .init(contract: contract, gateId: gateId) }
}

extension Datadog.Path.V2.DeploymentGate.Rules {
    public func get() async throws(Datadog.Failure) -> Datadog.DeploymentGateRulesResponse { try await self.contract.v2.deploymentGates.rules.get(gateId: self.gateId) }

    public func create(data: Datadog.CreateDeploymentRuleParamsData? = nil) async throws(Datadog.Failure) -> Datadog.DeploymentRuleResponse {
        try await self.contract.v2.deploymentGates.rules.create(gateId: self.gateId, DatadogContracts3.V2.DeploymentGates.Rules.Request.Create(data: data))
    }
}
