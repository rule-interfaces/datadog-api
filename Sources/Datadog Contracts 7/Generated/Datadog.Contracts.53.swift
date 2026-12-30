import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts7.V2.ErrorTracking.Ingestion {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.ErrorTrackingIngestionSummaryResponse
        }
    }
}

extension DatadogContracts7.V2.ErrorTracking.Ingestion.Summary: HTTP.Interface {}

extension DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/error-tracking/ingestion/summary"
        HTTP.Query.form(DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Request.GetQuery.self)
    }
}

extension DatadogContracts7.V2.ErrorTracking.Ingestion.Summary {
    public enum Request {}
}

extension DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[from]")
        public var filterFrom: Int64
        @Named("filter[to]")
        public var filterTo: Int64
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[source]")
        public var filterSource: Datadog.Joined<DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Request.GetQuery.FilterSource>?

        public init(
            filterFrom: Int64,
            filterTo: Int64,
            filterQuery: String? = nil,
            filterSource: Datadog.Joined<DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Request.GetQuery.FilterSource>? = nil
        ) {
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.filterQuery = filterQuery
            self.filterSource = filterSource
        }
    }
}

extension DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Request.GetQuery.FilterSource {
    public var description: String { rawValue }
}

extension DatadogContracts7.V2.ErrorTracking.Ingestion.Summary.Request.GetQuery {
    public enum FilterSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case apm
        case logs
        case rum
        case llmobs
    }
}
