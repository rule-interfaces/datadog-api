public import Coder
public import Datadog_Types
public import Datadog_Types_19
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension DatadogContracts24.V1.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopAvgMetrics: TopAvgMetrics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts24.V1.Usage.TopAvgMetrics.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.UsageTopAvgMetricsResponse
        }
    }
}

extension DatadogContracts24.V1.Usage.TopAvgMetrics: HTTP.Interface {}

extension DatadogContracts24.V1.Usage.TopAvgMetrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/usage/top_avg_metrics"
        HTTP.Query.form(DatadogContracts24.V1.Usage.TopAvgMetrics.Request.GetQuery.self)
    }
}

extension DatadogContracts24.V1.Usage.TopAvgMetrics {
    public enum Request {}
}

extension DatadogContracts24.V1.Usage.TopAvgMetrics.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var day: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var names: [String]?
        public var limit: Int32?
        public var nextRecordId: String?

        public init(
            month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            day: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            names: [String]? = nil,
            limit: Int32? = nil,
            nextRecordId: String? = nil
        ) {
            self.month = month
            self.day = day
            self.names = names
            self.limit = limit
            self.nextRecordId = nextRecordId
        }
    }
}
