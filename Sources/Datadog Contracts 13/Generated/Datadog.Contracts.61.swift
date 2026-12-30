import Coder_Macros
public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_17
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

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var delete: DatadogContracts13.V2.LlmObs.V1.Datasets.Delete { get }
            var draftState: DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState { get }
            var export: DatadogContracts13.V2.LlmObs.V1.Datasets.Export { get }
            var records: DatadogContracts13.V2.LlmObs.V1.Datasets.Records { get }
            var versions: DatadogContracts13.V2.LlmObs.V1.Datasets.Versions { get }
            func list(projectId: String, _ query: DatadogContracts13.V2.LlmObs.V1.Datasets.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetsResponse
            func create(
                projectId: String,
                _ request: DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Create
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.LLMObsDatasetResponse>
            func update(projectId: String, datasetId: String, _ request: DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Update) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetResponse
            func batchUpdate(
                projectId: String,
                datasetId: String,
                _ request: DatadogContracts13.V2.LlmObs.V1.Datasets.Request.BatchUpdate
            ) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetRecordsMutationResponse
            func clone(projectId: String, datasetId: String, _ request: DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Clone) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetResponse
            func restore(projectId: String, datasetId: String, _ request: DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Restore) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/llm-obs/v1/prompts/{}")
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.Datasets.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Datadog.LLMObsDatasetResponse.Codec>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Datadog.LLMObsDatasetResponse.coder)), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Update.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.BatchUpdate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        "batch_update"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Datasets.Request.BatchUpdate.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Clone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        "clone"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Clone.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Restore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1"
        \.projectId
        "datasets"
        \.datasetId
        "restore"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Restore.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[name]")
        public var filterName: String?
        @Named("filter[id]")
        public var filterId: String?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(filterName: String? = nil, filterId: String? = nil, pageCursor: String? = nil, pageLimit: Int64? = nil) {
            self.filterName = filterName
            self.filterId = filterId
            self.pageCursor = pageCursor
            self.pageLimit = pageLimit
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDatasetDataRequest

        public init(data: Datadog.LLMObsDatasetDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDatasetUpdateDataRequest

        public init(data: Datadog.LLMObsDatasetUpdateDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUpdate: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDatasetBatchUpdateDataRequest

        public init(data: Datadog.LLMObsDatasetBatchUpdateDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clone: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDatasetCloneDataRequest

        public init(data: Datadog.LLMObsDatasetCloneDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDatasetRestoreVersionDataRequest

        public init(data: Datadog.LLMObsDatasetRestoreVersionDataRequest) {
            self.data = data
        }
    }
}
