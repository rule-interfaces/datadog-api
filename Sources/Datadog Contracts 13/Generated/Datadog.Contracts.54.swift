public import Datadog_Types
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lock: Lock.Interface, Sendable {
        public protocol Interface {
            func update(projectId: String, datasetId: String) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetDraftStateResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Lock: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Lock.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        "draft_state/lock"
    }
}
