import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagAggregationEstimates: TagAggregationEstimates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts14.V2.Metrics.TagAggregationEstimates.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MetricTagAggregationEstimateListResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagAggregationEstimates: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.TagAggregationEstimates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/tag-aggregation-estimates"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.TagAggregationEstimates.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.TagAggregationEstimates {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.TagAggregationEstimates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[metric_name]")
        public var filterMetricName: String

        public init(filterMetricName: String) {
            self.filterMetricName = filterMetricName
        }
    }
}
