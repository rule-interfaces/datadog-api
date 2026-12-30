public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts6.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Anomalies: Anomalies.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts6.V2.Cost.Anomalies.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CostAnomaliesResponse
            func get(anomalyId: String) async throws(Datadog.Failure) -> Datadog.CostAnomalyResponse
        }
    }
}

extension DatadogContracts6.V2.Cost.Anomalies: HTTP.Interface {}

extension DatadogContracts6.V2.Cost.Anomalies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/anomalies"
        HTTP.Query.form(DatadogContracts6.V2.Cost.Anomalies.Request.ListQuery.self)
    }
}

extension DatadogContracts6.V2.Cost.Anomalies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/anomalies"
        \.anomalyId
    }
}

extension DatadogContracts6.V2.Cost.Anomalies {
    public enum Request {}
}

extension DatadogContracts6.V2.Cost.Anomalies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var start: Int64?
        public var end: Int64?
        public var filter: String?
        public var minAnomalousThreshold: String?
        public var minCostThreshold: String?
        public var dismissalCause: String?
        public var orderBy: String?
        public var order: String?
        public var limit: Int64?
        public var offset: Int64?
        public var providerIds: [String]?

        public init(
            start: Int64? = nil,
            end: Int64? = nil,
            filter: String? = nil,
            minAnomalousThreshold: String? = nil,
            minCostThreshold: String? = nil,
            dismissalCause: String? = nil,
            orderBy: String? = nil,
            order: String? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            providerIds: [String]? = nil
        ) {
            self.start = start
            self.end = end
            self.filter = filter
            self.minAnomalousThreshold = minAnomalousThreshold
            self.minCostThreshold = minCostThreshold
            self.dismissalCause = dismissalCause
            self.orderBy = orderBy
            self.order = order
            self.limit = limit
            self.offset = offset
            self.providerIds = providerIds
        }
    }
}
