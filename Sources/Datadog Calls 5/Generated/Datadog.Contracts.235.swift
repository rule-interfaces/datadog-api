public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment {
    public struct Holdout: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment {
    public func holdout(_ holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiment.Holdout { .init(contract: contract, experimentId: experimentId, holdoutId: holdoutId) }
}

extension Datadog.Path.V2.Experiment.Holdout {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.experiments.holdouts.delete(experimentId: self.experimentId, holdoutId: self.holdoutId) }
}
