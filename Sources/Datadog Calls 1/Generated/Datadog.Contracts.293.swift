import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_24

extension Datadog.Path.V2.Deployments.Gates {
    public struct Evaluation: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Deployments.Gates {
    public var evaluation: Datadog.Path.V2.Deployments.Gates.Evaluation { .init(contract: contract) }
}

extension Datadog.Path.V2.Deployments.Gates.Evaluation {
    public func create(data: Datadog.DeploymentGatesEvaluationRequestData) async throws(Datadog.Failure) -> Datadog.DeploymentGatesEvaluationResponse {
        try await self.contract.v2.deployments.gates.evaluation.create(DatadogContracts7.V2.Deployments.Gates.Evaluation.Request.Create(data: data))
    }
}
