public import Coder
public import Datadog_Types
public import Datadog_Types_17
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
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

extension DatadogContracts8.V2.Experiments.Results {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refresh: Refresh.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: DatadogContracts8.V2.Experiments.Results.Refresh.RequestValues.CallAsFunctionQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsRefreshExperimentResultsV2DTOArray
            func callAsFunction(
                experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts8.V2.Experiments.Results.Refresh.RequestValues.CallAsFunctionExperimentIdQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsRefreshExperimentResultsV2DTO
        }
    }
}

extension DatadogContracts8.V2.Experiments.Results.Refresh: HTTP.Interface {}

extension DatadogContracts8.V2.Experiments.Results.Refresh.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/results/refresh"
        HTTP.Query.form(DatadogContracts8.V2.Experiments.Results.Refresh.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.Results.Refresh.ExperimentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v2/experiments/bandits/{}/refresh")
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "results/refresh"
        HTTP.Query.form(DatadogContracts8.V2.Experiments.Results.Refresh.RequestValues.CallAsFunctionExperimentIdQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.Results.Refresh {
    public enum RequestValues {}
}

extension DatadogContracts8.V2.Experiments.Results.Refresh.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var fullRefresh: Bool?

        public init(fullRefresh: Bool? = nil) {
            self.fullRefresh = fullRefresh
        }
    }
}

extension DatadogContracts8.V2.Experiments.Results.Refresh.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionExperimentIdQuery: Hashable, Sendable, Form::Form.Coded {
        public var fullRefresh: Bool?

        public init(fullRefresh: Bool? = nil) {
            self.fullRefresh = fullRefresh
        }
    }
}
