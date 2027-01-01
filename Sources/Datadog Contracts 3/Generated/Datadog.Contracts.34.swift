import Coder_Macros
public import Datadog_Types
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

extension DatadogContracts3.V2.ErrorTracking.Ingestion {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SkipReasons: SkipReasons.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ErrorTrackingSkipReasonsResponse
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons: HTTP.Interface {}

extension DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/error-tracking/ingestion/skip_reasons"
        HTTP.Query.form(DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons {
    public enum Request {}
}

extension DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[id]")
        public var filterId: Datadog.Joined<String>?
        @Named("filter[source]")
        public var filterSource: Datadog.Joined<DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.Request.ListQuery.FilterSource>?

        public init(filterId: Datadog.Joined<String>? = nil, filterSource: Datadog.Joined<DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.Request.ListQuery.FilterSource>? = nil) {
            self.filterId = filterId
            self.filterSource = filterSource
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.Request.ListQuery.FilterSource {
    public var description: String { rawValue }
}

extension DatadogContracts3.V2.ErrorTracking.Ingestion.SkipReasons.Request.ListQuery {
    public enum FilterSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case apm
        case logs
        case rum
        case llmobs
    }
}
