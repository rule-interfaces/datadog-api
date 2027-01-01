public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_3
public import Datadog_Types_17
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment.Results {
    public struct Refresh: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment.Results {
    public var refresh: Datadog.Path.V2.Experiment.Results.Refresh { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.Experiment.Results.Refresh {
    public func callAsFunction(fullRefresh: Bool? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsRefreshExperimentResultsV2DTO {
        try await self.contract.v2.experiments.results.refresh(
            experimentId: self.experimentId,
            DatadogContracts3.V2.Experiments.Results.Refresh.RequestValues.CallAsFunctionExperimentIdQuery(fullRefresh: fullRefresh)
        )
    }
}
