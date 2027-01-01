public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_3
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment {
    public struct TrafficSummary: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment {
    public var trafficSummary: Datadog.Path.V2.Experiment.TrafficSummary { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.Experiment.TrafficSummary {
    public func get() async throws(Datadog.Failure) -> Datadog.ExperimentsTrafficSummaryV2DTO { try await self.contract.v2.experiments.trafficSummary.get(experimentId: self.experimentId) }
}
