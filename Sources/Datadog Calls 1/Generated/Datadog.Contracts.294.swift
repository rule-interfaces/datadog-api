public import Coder
import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Deployments.Gates.Evaluation {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Deployments.Gates.Evaluation {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Deployments.Gates.Evaluation.Item { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Deployments.Gates.Evaluation.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.DeploymentGatesEvaluationResultResponse { try await self.contract.v2.deployments.gates.evaluation.get(id: self.id) }
}
