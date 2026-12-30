import Coder_Macros
public import Datadog_Types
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

extension DatadogContracts15.V2.ObsPipelines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipelines: Pipelines.Interface, Sendable {
        public protocol Interface {
            var validate: DatadogContracts15.V2.ObsPipelines.Pipelines.Validate { get }
            func list(_ query: DatadogContracts15.V2.ObsPipelines.Pipelines.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListPipelinesResponse
            func create(_ request: DatadogContracts15.V2.ObsPipelines.Pipelines.Request.Create) async throws(Datadog.Failure) -> Datadog.ObservabilityPipeline
            func get(pipelineId: String) async throws(Datadog.Failure) -> Datadog.ObservabilityPipeline
            func replace(pipelineId: String, _ request: DatadogContracts15.V2.ObsPipelines.Pipelines.Request.Replace) async throws(Datadog.Failure) -> Datadog.ObservabilityPipeline
            func delete(pipelineId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines: HTTP.Interface {}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/obs-pipelines/pipelines"
        HTTP.Query.form(DatadogContracts15.V2.ObsPipelines.Pipelines.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/obs-pipelines/pipelines"
        HTTP.Body.json(DatadogContracts15.V2.ObsPipelines.Pipelines.Request.Create.self)
    }
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/obs-pipelines/pipelines"
        \.pipelineId
    }
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/obs-pipelines/pipelines"
        \.pipelineId
        HTTP.Body.json(DatadogContracts15.V2.ObsPipelines.Pipelines.Request.Replace.self)
    }
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/obs-pipelines/pipelines"
        \.pipelineId
    }
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines {
    public enum Request {}
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ObservabilityPipelineSpecData

        public init(data: Datadog.ObservabilityPipelineSpecData) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.ObsPipelines.Pipelines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ObservabilityPipelineData

        public init(data: Datadog.ObservabilityPipelineData) {
            self.data = data
        }
    }
}
