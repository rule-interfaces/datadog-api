public import Coder
public import Datadog_Types
public import Datadog_Types_18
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

extension DatadogContracts18.V2.Rum.Query.Timeseries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.RUMTimeseriesAggregateResponse
        }
    }
}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/query/timeseries/aggregate"
        HTTP.Query.form(DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery.self).minimum(1, "aggregations") { $0.aggregations.elements.count }
    }
}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var timeseriesName: DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery.TimeseriesName
        public var from: Int64
        public var to: Int64
        public var aggregations: Datadog.Joined<DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery.Aggregations>

        public init(
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            timeseriesName: DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery.TimeseriesName,
            from: Int64,
            to: Int64,
            aggregations: Datadog.Joined<DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery.Aggregations>
        ) {
            self.sessionId = sessionId
            self.applicationId = applicationId
            self.timeseriesName = timeseriesName
            self.from = from
            self.to = to
            self.aggregations = aggregations
        }
    }
}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery.TimeseriesName {
    public var description: String { rawValue }
}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery.Aggregations {
    public var description: String { rawValue }
}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery {
    public enum TimeseriesName: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case cpu
        case memory
    }
}

extension DatadogContracts18.V2.Rum.Query.Timeseries.Aggregate.Request.GetQuery {
    public enum Aggregations: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case min
        case max
        case avg
        case sum
    }
}
