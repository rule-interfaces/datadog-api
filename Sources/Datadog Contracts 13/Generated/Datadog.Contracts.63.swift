public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V2.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(experimentId: String) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentEventsV2Response
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V2.Experiments.Events: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V2.Experiments.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v2/experiments"
        \.experimentId
        "events"
    }
}
