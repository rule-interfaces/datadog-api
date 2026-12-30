import Coder_Macros
public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_17
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var delete: DatadogContracts13.V2.LlmObs.V1.Projects.Delete { get }
            func list(_ query: DatadogContracts13.V2.LlmObs.V1.Projects.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LLMObsProjectsResponse
            func create(_ request: DatadogContracts13.V2.LlmObs.V1.Projects.Request.Create) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.LLMObsProjectResponse>
            func update(projectId: String, _ request: DatadogContracts13.V2.LlmObs.V1.Projects.Request.Update) async throws(Datadog.Failure) -> Datadog.LLMObsProjectResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Projects: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/projects"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.Projects.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/projects"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Projects.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Datadog.LLMObsProjectResponse.Codec>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Datadog.LLMObsProjectResponse.coder)), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/llm-obs/v1/projects"
        \.projectId
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Projects.Request.Update.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Projects {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Projects.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[id]")
        public var filterId: String?
        @Named("filter[name]")
        public var filterName: String?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(filterId: String? = nil, filterName: String? = nil, pageCursor: String? = nil, pageLimit: Int64? = nil) {
            self.filterId = filterId
            self.filterName = filterName
            self.pageCursor = pageCursor
            self.pageLimit = pageLimit
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsProjectDataRequest

        public init(data: Datadog.LLMObsProjectDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsProjectUpdateDataRequest

        public init(data: Datadog.LLMObsProjectUpdateDataRequest) {
            self.data = data
        }
    }
}
