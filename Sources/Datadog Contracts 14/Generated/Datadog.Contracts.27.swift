import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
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
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts14.V2.Metrics.Metadata.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MetricMetadataListResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics.Metadata: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.Metadata.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/metadata"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.Metadata.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.Metadata {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.Metadata.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[metric_name]")
        public var filterMetricName: String

        public init(filterMetricName: String) {
            self.filterMetricName = filterMetricName
        }
    }
}
