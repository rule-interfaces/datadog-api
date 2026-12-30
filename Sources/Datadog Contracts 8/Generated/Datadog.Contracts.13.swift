public import Coder
public import Datadog_Types
public import Datadog_Types_17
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

extension DatadogContracts8.V2.Experiments.Holdouts.Results {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refresh: Refresh.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts8.V2.Experiments.Holdouts.Results.Refresh.RequestValues.CallAsFunctionQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutResultsRefreshV2DTO
        }
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Results.Refresh: HTTP.Interface {}

extension DatadogContracts8.V2.Experiments.Holdouts.Results.Refresh.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/holdouts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "results/refresh"
        HTTP.Query.form(DatadogContracts8.V2.Experiments.Holdouts.Results.Refresh.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Results.Refresh {
    public enum RequestValues {}
}

extension DatadogContracts8.V2.Experiments.Holdouts.Results.Refresh.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var fullRefresh: Bool?

        public init(fullRefresh: Bool? = nil) {
            self.fullRefresh = fullRefresh
        }
    }
}
