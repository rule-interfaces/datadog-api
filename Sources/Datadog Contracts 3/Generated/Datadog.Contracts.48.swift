public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.Events.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PipelineOrder: PipelineOrder.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.EventPipelineOrderResponse
            func replace(_ request: DatadogContracts3.V2.Events.Config.PipelineOrder.Request.Replace) async throws(Datadog.Failure) -> Datadog.EventPipelineOrderResponse
        }
    }
}

extension DatadogContracts3.V2.Events.Config.PipelineOrder: HTTP.Interface {}

extension DatadogContracts3.V2.Events.Config.PipelineOrder.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/events/config/pipeline_order"
    }
}

extension DatadogContracts3.V2.Events.Config.PipelineOrder.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/events/config/pipeline_order"
        HTTP.Body.json(DatadogContracts3.V2.Events.Config.PipelineOrder.Request.Replace.self)
    }
}

extension DatadogContracts3.V2.Events.Config.PipelineOrder {
    public enum Request {}
}

extension DatadogContracts3.V2.Events.Config.PipelineOrder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EventPipelineOrderUpdateData

        public init(data: Datadog.EventPipelineOrderUpdateData) {
            self.data = data
        }
    }
}
