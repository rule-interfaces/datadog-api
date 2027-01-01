public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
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
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            func list(
                holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts3.V2.Experiments.Holdouts.Experiments.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsCoveredExperimentV2DTOArray
        }
    }
}

extension DatadogContracts3.V2.Experiments.Holdouts.Experiments: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.Holdouts.Experiments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/holdouts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "experiments"
        HTTP.Query.form(DatadogContracts3.V2.Experiments.Holdouts.Experiments.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.Holdouts.Experiments {
    public enum Request {}
}

extension DatadogContracts3.V2.Experiments.Holdouts.Experiments.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(pageOffset: Int64? = nil, pageLimit: Int64? = nil) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
        }
    }
}
