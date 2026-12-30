public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Logs.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ArchiveOrder: ArchiveOrder.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.LogsArchiveOrder
            func replace(_ request: DatadogContracts14.V2.Logs.Config.ArchiveOrder.Request.Replace) async throws(Datadog.Failure) -> Datadog.LogsArchiveOrder
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.ArchiveOrder: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Config.ArchiveOrder.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/archive-order"
    }
}

extension DatadogContracts14.V2.Logs.Config.ArchiveOrder.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/logs/config/archive-order"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.ArchiveOrder.Request.Replace.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.ArchiveOrder {
    public enum Request {}
}

extension DatadogContracts14.V2.Logs.Config.ArchiveOrder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LogsArchiveOrderDefinition?

        public init(data: Datadog.LogsArchiveOrderDefinition? = nil) {
            self.data = data
        }
    }
}
