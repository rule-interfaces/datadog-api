public import Coder
public import Datadog_Calls_1
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment.MetricGroups {
    public struct FromCollection: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment.MetricGroups {
    public var fromCollection: Datadog.Path.V2.Experiment.MetricGroups.FromCollection { .init(contract: contract, experimentId: experimentId) }
}
