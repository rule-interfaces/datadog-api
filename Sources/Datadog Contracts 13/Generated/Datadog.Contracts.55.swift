public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unlock: Unlock.Interface, Sendable {
        public protocol Interface {
            func update(projectId: String, datasetId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Unlock: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Unlock.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        "draft_state/unlock"
    }
}
