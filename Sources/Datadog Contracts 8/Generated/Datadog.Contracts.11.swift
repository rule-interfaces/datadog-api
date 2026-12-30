public import Coder
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts8.V2.Experiments.Holdouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnalysisPlan: AnalysisPlan.Interface, Sendable {
        public protocol Interface {
            func get(holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutAnalysisPlanV2Response
            func update(
                holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutAnalysisPlanV2MutationResponse
        }
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan: HTTP.Interface {}

extension DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/holdouts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "analysis-plan"
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experiments/holdouts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "analysis-plan"
        HTTP.Body.json(DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan.Request.Update.self)
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan {
    public enum Request {}
}

extension DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsHoldoutAnalysisPlanV2RequestData

        public init(data: Datadog.ExperimentsHoldoutAnalysisPlanV2RequestData) {
            self.data = data
        }
    }
}
