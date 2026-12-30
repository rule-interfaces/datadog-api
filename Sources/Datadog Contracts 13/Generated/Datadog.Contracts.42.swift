public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.Spans.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.LLMObsSpansResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/spans/events/search"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsSearchSpansRequestData

        public init(data: Datadog.LLMObsSearchSpansRequestData) {
            self.data = data
        }
    }
}
