import Coder_Macros
public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_21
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
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            var delete: DatadogContracts13.V2.LlmObs.V1.Experiments.Delete { get }
            var events: DatadogContracts13.V2.LlmObs.V1.Experiments.Events { get }
            func list(_ query: DatadogContracts13.V2.LlmObs.V1.Experiments.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentsResponse
            func create(_ request: DatadogContracts13.V2.LlmObs.V1.Experiments.Request.Create) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.LLMObsExperimentResponse>
            func update(experimentId: String, _ request: DatadogContracts13.V2.LlmObs.V1.Experiments.Request.Update) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/experiments"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.Experiments.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/experiments"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Experiments.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Datadog.LLMObsExperimentResponse.Codec>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Datadog.LLMObsExperimentResponse.coder)), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/llm-obs/v1/experiments"
        \.experimentId
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Experiments.Request.Update.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[project_id]")
        public var filterProjectId: String?
        @Named("filter[dataset_id]")
        public var filterDatasetId: String?
        @Named("filter[id]")
        public var filterId: String?
        @Named("filter[name]")
        public var filterName: String?
        @Named("filter[experiment]")
        public var filterExperiment: String?
        @Named("filter[metadata]")
        public var filterMetadata: String?
        @Named("filter[parent_experiment_id]")
        public var filterParentExperimentId: String?
        @Named("filter[is_deleted]")
        public var filterIsDeleted: Bool?
        @Named("include[user_data]")
        public var includeUserData: Bool?
        @Named("include[dataset_names]")
        public var includeDatasetNames: Bool?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(
            filterProjectId: String? = nil,
            filterDatasetId: String? = nil,
            filterId: String? = nil,
            filterName: String? = nil,
            filterExperiment: String? = nil,
            filterMetadata: String? = nil,
            filterParentExperimentId: String? = nil,
            filterIsDeleted: Bool? = nil,
            includeUserData: Bool? = nil,
            includeDatasetNames: Bool? = nil,
            pageCursor: String? = nil,
            pageLimit: Int64? = nil
        ) {
            self.filterProjectId = filterProjectId
            self.filterDatasetId = filterDatasetId
            self.filterId = filterId
            self.filterName = filterName
            self.filterExperiment = filterExperiment
            self.filterMetadata = filterMetadata
            self.filterParentExperimentId = filterParentExperimentId
            self.filterIsDeleted = filterIsDeleted
            self.includeUserData = includeUserData
            self.includeDatasetNames = includeDatasetNames
            self.pageCursor = pageCursor
            self.pageLimit = pageLimit
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsExperimentDataRequest

        public init(data: Datadog.LLMObsExperimentDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsExperimentUpdateDataRequest

        public init(data: Datadog.LLMObsExperimentUpdateDataRequest) {
            self.data = data
        }
    }
}
