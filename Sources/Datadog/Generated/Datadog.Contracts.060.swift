public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_3
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment {
    public struct Results: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment {
    public var results: Datadog.Path.V2.Experiment.Results { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.Experiment.Results {
    public func list() async throws(Datadog.Failure) -> Datadog.ExperimentsVariantResultsV2DTOArray { try await self.contract.v2.experiments.results.list(experimentId: self.experimentId) }
}
