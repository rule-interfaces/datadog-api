public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts17.V2.Query.Timeseries.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.TimeseriesFormulaQueryResponse
        }
    }
}

extension DatadogContracts17.V2.Query.Timeseries: HTTP.Interface {}

extension DatadogContracts17.V2.Query.Timeseries.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/query/timeseries"
        HTTP.Body.json(DatadogContracts17.V2.Query.Timeseries.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts17.V2.Query.Timeseries {
    public enum RequestValues {}
}

extension DatadogContracts17.V2.Query.Timeseries.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TimeseriesFormulaRequest

        public init(data: Datadog.TimeseriesFormulaRequest) {
            self.data = data
        }
    }
}
