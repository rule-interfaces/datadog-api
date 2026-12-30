public import Datadog_Types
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
    public struct PipelineOrder: PipelineOrder.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.LogsPipelinesOrder
            func replace(_ request: DatadogContracts23.V1.Logs.Config.PipelineOrder.Request.Replace) async throws(Datadog.Failure) -> Datadog.LogsPipelinesOrder
        }
    }
}

extension DatadogContracts23.V1.Logs.Config.PipelineOrder: HTTP.Interface {}

extension DatadogContracts23.V1.Logs.Config.PipelineOrder.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/logs/config/pipeline-order"
    }
}

extension DatadogContracts23.V1.Logs.Config.PipelineOrder.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/logs/config/pipeline-order"
        HTTP.Body.json(DatadogContracts23.V1.Logs.Config.PipelineOrder.Request.Replace.self)
    }
}

extension DatadogContracts23.V1.Logs.Config.PipelineOrder {
    public enum Request {}
}

extension DatadogContracts23.V1.Logs.Config.PipelineOrder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var pipelineIds: [String]

        public init(pipelineIds: [String]) {
            self.pipelineIds = pipelineIds
        }
    }
}
