public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment {
    public struct Diagnostics: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment {
    public var diagnostics: Datadog.Path.V2.Experiment.Diagnostics { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.Experiment.Diagnostics {
    public func get() async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentDiagnosticsV2DTO { try await self.contract.v2.experiments.diagnostics.get(experimentId: self.experimentId) }
}
