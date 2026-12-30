import Coder_Macros
public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V3.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(experimentId: String, _ query: DatadogContracts13.V2.LlmObs.V3.Experiments.Events.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentEventsV2Response
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V3.Experiments.Events: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V3.Experiments.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v3/experiments"
        \.experimentId
        "events"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V3.Experiments.Events.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V3.Experiments.Events {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V3.Experiments.Events.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[cursor]")
        public var pageCursor: String?

        public init(pageLimit: Int64? = nil, pageCursor: String? = nil) {
            self.pageLimit = pageLimit
            self.pageCursor = pageCursor
        }
    }
}
