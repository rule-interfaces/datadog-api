import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            var delete: DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Delete { get }
            func list(
                projectId: String,
                datasetId: String,
                _ query: DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetRecordsListResponse
            func create(
                projectId: String,
                datasetId: String,
                _ request: DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request.Create
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.LLMObsDatasetRecordsMutationResponse>
            func update(
                projectId: String,
                datasetId: String,
                _ request: DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetRecordsMutationResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Records: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Records.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/llm-obs/v1/annotation-queues/{}/annotated-interactions/{}", "api/v2/llm-obs/v1/prompts/{}/versions/{}")
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        "records"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        "records"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Datadog.LLMObsDatasetRecordsMutationResponse.Codec>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Datadog.LLMObsDatasetRecordsMutationResponse.coder)), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("api/v2/llm-obs/v1/prompts/{}/versions/{}")
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        "records"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request.Update.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Records {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[version]")
        public var filterVersion: Int64?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(filterVersion: Int64? = nil, pageCursor: String? = nil, pageLimit: Int64? = nil) {
            self.filterVersion = filterVersion
            self.pageCursor = pageCursor
            self.pageLimit = pageLimit
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDatasetRecordsDataRequest

        public init(data: Datadog.LLMObsDatasetRecordsDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDatasetRecordsUpdateDataRequest

        public init(data: Datadog.LLMObsDatasetRecordsUpdateDataRequest) {
            self.data = data
        }
    }
}
