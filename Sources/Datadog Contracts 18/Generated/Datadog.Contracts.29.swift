public import Coder
public import Datadog_Types
public import Datadog_Types_21
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts18.V2.Rum.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            var aggregate: DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate { get }
            func get(_ query: DatadogContracts18.V2.Rum.Query.Timeseries.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.RUMTimeseriesResponse
        }
    }
}

extension DatadogContracts18.V2.Rum.Query.Timeseries: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/query/timeseries"
        HTTP.Query.form(DatadogContracts18.V2.Rum.Query.Timeseries.Request.GetQuery.self)
    }
}

extension DatadogContracts18.V2.Rum.Query.Timeseries {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var timeseriesName: DatadogContracts18.V2.Rum.Query.Timeseries.Request.GetQuery.TimeseriesName
        public var from: Int64
        public var to: Int64

        public init(
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            timeseriesName: DatadogContracts18.V2.Rum.Query.Timeseries.Request.GetQuery.TimeseriesName,
            from: Int64,
            to: Int64
        ) {
            self.sessionId = sessionId
            self.applicationId = applicationId
            self.timeseriesName = timeseriesName
            self.from = from
            self.to = to
        }
    }
}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Request.GetQuery.TimeseriesName {
    public var description: String { rawValue }
}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Request.GetQuery {
    public enum TimeseriesName: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case cpu
        case memory
    }
}
