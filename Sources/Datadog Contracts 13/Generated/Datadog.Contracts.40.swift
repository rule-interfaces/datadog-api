public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.Prompts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(promptId: String) async throws(Datadog.Failure) -> Datadog.LLMObsPromptVersionsResponse
            func create(promptId: String, _ request: DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Request.Create) async throws(Datadog.Failure) -> Datadog.LLMObsPromptVersionResponse
            func get(promptId: String, version: Int64) async throws(Datadog.Failure) -> Datadog.LLMObsPromptVersionResponse
            func update(
                promptId: String,
                version: Int64,
                _ request: DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.LLMObsPromptVersionResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Versions: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/prompts"
        \.promptId
        "versions"
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/prompts"
        \.promptId
        "versions"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Request.Create.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/prompts"
        \.promptId
        "versions"
        \.version
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/llm-obs/v1/prompts"
        \.promptId
        "versions"
        \.version
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Request.Update.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Versions {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsCreatePromptVersionData

        public init(data: Datadog.LLMObsCreatePromptVersionData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsUpdatePromptVersionData

        public init(data: Datadog.LLMObsUpdatePromptVersionData) {
            self.data = data
        }
    }
}
