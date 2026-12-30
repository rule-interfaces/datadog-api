public import Datadog_Types
public import Datadog_Types_12
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension DatadogContracts13.V2.LlmObs.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list(integration: String) async throws(Datadog.Failure) -> [Datadog.LLMObsIntegrationAccount]
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Integrations.Accounts: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Integrations.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/integrations"
        \.integration
        "accounts"
    }
}
