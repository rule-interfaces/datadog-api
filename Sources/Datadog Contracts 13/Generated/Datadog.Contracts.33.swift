public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(experimentId: String) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentSpansResponse
            func create(experimentId: String, _ request: DatadogContracts13.V2.LlmObs.V1.Experiments.Events.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.Events: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/experiments"
        \.experimentId
        "events"
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.Events.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/experiments"
        \.experimentId
        "events"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Experiments.Events.Request.Create.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.Events {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsExperimentEventsDataRequest

        public init(data: Datadog.LLMObsExperimentEventsDataRequest) {
            self.data = data
        }
    }
}
