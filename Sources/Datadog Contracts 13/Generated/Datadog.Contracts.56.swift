public import Datadog_Types
public import Datadog_Types_21
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DraftState: DraftState.Interface, Sendable {
        public protocol Interface {
            var lock: DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Lock { get }
            var unlock: DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Unlock { get }
            func get(projectId: String, datasetId: String) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetDraftStateResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/llm-obs/v1/annotation-queues/{}/annotated-interactions/{}", "api/v2/llm-obs/v1/prompts/{}/versions/{}")
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        "draft_state"
    }
}
