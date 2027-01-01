public import Coder
public import Datadog_Types
public import Datadog_Types_24
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts3.V2.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Results: Results.Interface, Sendable {
        public protocol Interface {
            var refresh: DatadogContracts3.V2.Experiments.Results.Refresh { get }
            func list(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ExperimentsVariantResultsV2DTOArray
        }
    }
}

extension DatadogContracts3.V2.Experiments.Results: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.Results.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v2/experiments/bandits/{}",
            "api/v2/experiments/exposure-sql-models/{}",
            "api/v2/experiments/holdouts/{}",
            "api/v2/experiments/metric-collections/{}",
            "api/v2/experiments/metric-sql-models/{}",
            "api/v2/experiments/metrics/{}",
            "api/v2/experiments/protocols/{}",
            "api/v2/experiments/subject-types/{}"
        )
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "results"
    }
}
