public import Coder
public import Datadog_Types
public import Datadog_Types_24
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts3.V2.Experiments.Holdouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Results: Results.Interface, Sendable {
        public protocol Interface {
            var refresh: DatadogContracts3.V2.Experiments.Holdouts.Results.Refresh { get }
            func list(
                holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts3.V2.Experiments.Holdouts.Results.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutVariantResultsV2DTOArray
        }
    }
}

extension DatadogContracts3.V2.Experiments.Holdouts.Results: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.Holdouts.Results.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/holdouts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "results"
        HTTP.Query.form(DatadogContracts3.V2.Experiments.Holdouts.Results.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.Holdouts.Results {
    public enum Request {}
}

extension DatadogContracts3.V2.Experiments.Holdouts.Results.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var phase: DatadogContracts3.V2.Experiments.Holdouts.Results.Request.ListQuery.Phase

        public init(phase: DatadogContracts3.V2.Experiments.Holdouts.Results.Request.ListQuery.Phase) {
            self.phase = phase
        }
    }
}

extension DatadogContracts3.V2.Experiments.Holdouts.Results.Request.ListQuery.Phase {
    public var description: String { rawValue }
}

extension DatadogContracts3.V2.Experiments.Holdouts.Results.Request.ListQuery {
    public enum Phase: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case preliminary
        case primary
    }
}
