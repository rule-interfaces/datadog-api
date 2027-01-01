public import Datadog_Types
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Logs.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IndexOrder: IndexOrder.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.LogsIndexesOrder
            func replace(_ request: DatadogContracts14.V1.Logs.Config.IndexOrder.Request.Replace) async throws(Datadog.Failure) -> Datadog.LogsIndexesOrder
        }
    }
}

extension DatadogContracts14.V1.Logs.Config.IndexOrder: HTTP.Interface {}

extension DatadogContracts14.V1.Logs.Config.IndexOrder.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/logs/config/index-order"
    }
}

extension DatadogContracts14.V1.Logs.Config.IndexOrder.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/logs/config/index-order"
        HTTP.Body.json(DatadogContracts14.V1.Logs.Config.IndexOrder.Request.Replace.self)
    }
}

extension DatadogContracts14.V1.Logs.Config.IndexOrder {
    public enum Request {}
}

extension DatadogContracts14.V1.Logs.Config.IndexOrder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var indexNames: [String]

        public init(indexNames: [String]) {
            self.indexNames = indexNames
        }
    }
}
