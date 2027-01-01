public import Datadog_Types
public import Datadog_Types_6
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.Apm.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetentionFiltersExecutionOrder: RetentionFiltersExecutionOrder.Interface, Sendable {
        public protocol Interface {
            func replace(_ request: DatadogContracts1.V2.Apm.Config.RetentionFiltersExecutionOrder.Request.Replace) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.Apm.Config.RetentionFiltersExecutionOrder: HTTP.Interface {}

extension DatadogContracts1.V2.Apm.Config.RetentionFiltersExecutionOrder.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/apm/config/retention-filters-execution-order"
        HTTP.Body.json(DatadogContracts1.V2.Apm.Config.RetentionFiltersExecutionOrder.Request.Replace.self)
    }
}

extension DatadogContracts1.V2.Apm.Config.RetentionFiltersExecutionOrder {
    public enum Request {}
}

extension DatadogContracts1.V2.Apm.Config.RetentionFiltersExecutionOrder.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RetentionFilterWithoutAttributes]

        public init(data: [Datadog.RetentionFilterWithoutAttributes]) {
            self.data = data
        }
    }
}
