public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.Events.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipelines: Pipelines.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.EventPipelinesListResponse
            func create(_ request: DatadogContracts3.V2.Events.Config.Pipelines.Request.Create) async throws(Datadog.Failure) -> Datadog.EventPipelineResponse
            func get(pipelineId: String) async throws(Datadog.Failure) -> Datadog.EventPipelineResponse
            func replace(pipelineId: String, _ request: DatadogContracts3.V2.Events.Config.Pipelines.Request.Replace) async throws(Datadog.Failure) -> Datadog.EventPipelineResponse
            func delete(pipelineId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Events.Config.Pipelines: HTTP.Interface {}

extension DatadogContracts3.V2.Events.Config.Pipelines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/events/config/pipelines"
    }
}

extension DatadogContracts3.V2.Events.Config.Pipelines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/events/config/pipelines"
        HTTP.Body.json(DatadogContracts3.V2.Events.Config.Pipelines.Request.Create.self)
    }
}

extension DatadogContracts3.V2.Events.Config.Pipelines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/events/config/pipelines"
        \.pipelineId
    }
}

extension DatadogContracts3.V2.Events.Config.Pipelines.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/events/config/pipelines"
        \.pipelineId
        HTTP.Body.json(DatadogContracts3.V2.Events.Config.Pipelines.Request.Replace.self)
    }
}

extension DatadogContracts3.V2.Events.Config.Pipelines.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/events/config/pipelines"
        \.pipelineId
    }
}

extension DatadogContracts3.V2.Events.Config.Pipelines {
    public enum Request {}
}

extension DatadogContracts3.V2.Events.Config.Pipelines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EventPipelineCreateData

        public init(data: Datadog.EventPipelineCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Events.Config.Pipelines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EventPipelineUpdateData

        public init(data: Datadog.EventPipelineUpdateData) {
            self.data = data
        }
    }
}
