public import Coder
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts3.V2.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnalysisPlan: AnalysisPlan.Interface, Sendable {
        public protocol Interface {
            func get(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ExperimentsAnalysisPlanV2DTO
            func update(
                experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts3.V2.Experiments.AnalysisPlan.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsAnalysisPlanV2MutationResponse
        }
    }
}

extension DatadogContracts3.V2.Experiments.AnalysisPlan: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.AnalysisPlan.Get: HTTP.Operation {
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
        "analysis-plan"
    }
}

extension DatadogContracts3.V2.Experiments.AnalysisPlan.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except(
            "api/v2/experiments/bandits/{}",
            "api/v2/experiments/holdouts/{}",
            "api/v2/experiments/metric-collections/{}",
            "api/v2/experiments/metrics/{}",
            "api/v2/experiments/protocols/{}",
            "api/v2/experiments/subject-types/{}"
        )
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "analysis-plan"
        HTTP.Body.json(DatadogContracts3.V2.Experiments.AnalysisPlan.Request.Update.self)
    }
}

extension DatadogContracts3.V2.Experiments.AnalysisPlan {
    public enum Request {}
}

extension DatadogContracts3.V2.Experiments.AnalysisPlan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsAnalysisPlanWriteV2RequestData

        public init(data: Datadog.ExperimentsAnalysisPlanWriteV2RequestData) {
            self.data = data
        }
    }
}
