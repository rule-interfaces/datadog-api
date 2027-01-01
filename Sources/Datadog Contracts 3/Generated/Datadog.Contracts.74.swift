public import Coder
public import Datadog_Types
public import Datadog_Types_20
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts3.V2.Experiments.MetricGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FromCollection: FromCollection.Interface, Sendable {
        public protocol Interface {
            func update(
                experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                metricCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentMetricGroupMutationV2
        }
    }
}

extension DatadogContracts3.V2.Experiments.MetricGroups.FromCollection: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.MetricGroups.FromCollection.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "metric-groups/from-collection"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
