import Coder_Macros
public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_21
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prompts: Prompts.Interface, Sendable {
        public protocol Interface {
            var versions: DatadogContracts13.V2.LlmObs.V1.Prompts.Versions { get }
            func list(_ query: DatadogContracts13.V2.LlmObs.V1.Prompts.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LLMObsPromptsResponse
            func create(_ request: DatadogContracts13.V2.LlmObs.V1.Prompts.Request.Create) async throws(Datadog.Failure) -> Datadog.LLMObsCreatePromptResponse
            func get(promptId: String, _ query: DatadogContracts13.V2.LlmObs.V1.Prompts.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.LLMObsPromptSDKResponse
            func update(promptId: String, _ request: DatadogContracts13.V2.LlmObs.V1.Prompts.Request.Update) async throws(Datadog.Failure) -> Datadog.LLMObsPromptResponse
            func delete(promptId: String) async throws(Datadog.Failure) -> Datadog.LLMObsDeletedPromptResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/prompts"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.Prompts.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/prompts"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Prompts.Request.Create.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/prompts"
        \.promptId
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.Prompts.Request.GetQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/llm-obs/v1/prompts"
        \.promptId
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Prompts.Request.Update.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/llm-obs/v1/prompts"
        \.promptId
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[prompt_id]")
        public var filterPromptId: String?

        public init(filterPromptId: String? = nil) {
            self.filterPromptId = filterPromptId
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsCreatePromptData

        public init(data: Datadog.LLMObsCreatePromptData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var label: String?

        public init(label: String? = nil) {
            self.label = label
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Prompts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsUpdatePromptData

        public init(data: Datadog.LLMObsUpdatePromptData) {
            self.data = data
        }
    }
}
