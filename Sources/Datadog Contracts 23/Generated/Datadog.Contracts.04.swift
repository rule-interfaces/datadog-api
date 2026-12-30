public import Datadog_Types
public import Datadog_Types_24
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts23.V1.Logs.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipelines: Pipelines.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> [Datadog.LogsPipeline]
            func create(_ request: DatadogContracts23.V1.Logs.Config.Pipelines.Request.Create) async throws(Datadog.Failure) -> Datadog.LogsPipeline
            func get(pipelineId: String) async throws(Datadog.Failure) -> Datadog.LogsPipeline
            func replace(pipelineId: String, _ request: DatadogContracts23.V1.Logs.Config.Pipelines.Request.Replace) async throws(Datadog.Failure) -> Datadog.LogsPipeline
            func delete(pipelineId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts23.V1.Logs.Config.Pipelines: HTTP.Interface {}

extension DatadogContracts23.V1.Logs.Config.Pipelines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/logs/config/pipelines"
    }
}

extension DatadogContracts23.V1.Logs.Config.Pipelines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/logs/config/pipelines"
        HTTP.Body.json(DatadogContracts23.V1.Logs.Config.Pipelines.Request.Create.self)
    }
}

extension DatadogContracts23.V1.Logs.Config.Pipelines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/logs/config/pipelines"
        \.pipelineId
    }
}

extension DatadogContracts23.V1.Logs.Config.Pipelines.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/logs/config/pipelines"
        \.pipelineId
        HTTP.Body.json(DatadogContracts23.V1.Logs.Config.Pipelines.Request.Replace.self)
    }
}

extension DatadogContracts23.V1.Logs.Config.Pipelines.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/logs/config/pipelines"
        \.pipelineId
    }
}

extension DatadogContracts23.V1.Logs.Config.Pipelines {
    public enum Request {}
}

extension DatadogContracts23.V1.Logs.Config.Pipelines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var filter: Datadog.LogsFilter?
        public var id: String?
        public var isEnabled: Bool?
        public var isReadOnly: Bool?
        public var processors: [Datadog.LogsProcessor]?
        public var tags: [String]?
        public var type: String?

        public init(
            name: String,
            description: String? = nil,
            filter: Datadog.LogsFilter? = nil,
            id: String? = nil,
            isEnabled: Bool? = nil,
            isReadOnly: Bool? = nil,
            processors: [Datadog.LogsProcessor]? = nil,
            tags: [String]? = nil,
            type: String? = nil
        ) {
            self.name = name
            self.description = description
            self.filter = filter
            self.id = id
            self.isEnabled = isEnabled
            self.isReadOnly = isReadOnly
            self.processors = processors
            self.tags = tags
            self.type = type
        }
    }
}

extension DatadogContracts23.V1.Logs.Config.Pipelines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var filter: Datadog.LogsFilter?
        public var id: String?
        public var isEnabled: Bool?
        public var isReadOnly: Bool?
        public var processors: [Datadog.LogsProcessor]?
        public var tags: [String]?
        public var type: String?

        public init(
            name: String,
            description: String? = nil,
            filter: Datadog.LogsFilter? = nil,
            id: String? = nil,
            isEnabled: Bool? = nil,
            isReadOnly: Bool? = nil,
            processors: [Datadog.LogsProcessor]? = nil,
            tags: [String]? = nil,
            type: String? = nil
        ) {
            self.name = name
            self.description = description
            self.filter = filter
            self.id = id
            self.isEnabled = isEnabled
            self.isReadOnly = isReadOnly
            self.processors = processors
            self.tags = tags
            self.type = type
        }
    }
}
