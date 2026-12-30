public import Datadog_Types
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension DatadogContracts13.V2.LlmObs.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list(integration: String, accountId: String) async throws(Datadog.Failure) -> [Datadog.LLMObsIntegrationModel]
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Integrations.Models: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Integrations.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/integrations"
        \.integration
        \.accountId
        "models"
    }
}
