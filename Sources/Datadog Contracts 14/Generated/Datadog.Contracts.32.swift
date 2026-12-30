public import Datadog_Types
public import Datadog_Types_15
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Metrics.TagIndexingRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Order: Order.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts14.V2.Metrics.TagIndexingRules.Order.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Order: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Order.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/metrics/tag-indexing-rules/order"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.TagIndexingRules.Order.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Order {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Order.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TagIndexingRuleOrderData

        public init(data: Datadog.TagIndexingRuleOrderData) {
            self.data = data
        }
    }
}
