public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.Experimentation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts13.V2.LlmObs.V1.Experimentation.Search.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.LLMObsExperimentationSearchResponse>
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.Search: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/experimentation/search"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Experimentation.Search.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Datadog.LLMObsExperimentationSearchResponse.Codec>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Datadog.LLMObsExperimentationSearchResponse.coder)), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.Search {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsExperimentationSearchDataRequest

        public init(data: Datadog.LLMObsExperimentationSearchDataRequest) {
            self.data = data
        }
    }
}
