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

extension DatadogContracts13.V2.LlmObs.V1.Experimentation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SimpleSearch: SimpleSearch.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts13.V2.LlmObs.V1.Experimentation.SimpleSearch.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentationSimpleSearchResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.SimpleSearch: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.SimpleSearch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/experimentation/simple-search"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Experimentation.SimpleSearch.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.SimpleSearch {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.SimpleSearch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsExperimentationSimpleSearchDataRequest

        public init(data: Datadog.LLMObsExperimentationSimpleSearchDataRequest) {
            self.data = data
        }
    }
}
