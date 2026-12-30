public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts21.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesAnomalyInvestigations: TimeseriesAnomalyInvestigations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts21.V2.TimeseriesAnomalyInvestigations.Request.Create) async throws(Datadog.Failure) -> Datadog.TimeseriesAnomalyInvestigationResponse
        }
    }
}

extension DatadogContracts21.V2.TimeseriesAnomalyInvestigations: HTTP.Interface {}

extension DatadogContracts21.V2.TimeseriesAnomalyInvestigations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/timeseries-anomaly-investigations"
        HTTP.Body.json(DatadogContracts21.V2.TimeseriesAnomalyInvestigations.Request.Create.self)
    }
}

extension DatadogContracts21.V2.TimeseriesAnomalyInvestigations {
    public enum Request {}
}

extension DatadogContracts21.V2.TimeseriesAnomalyInvestigations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TimeseriesAnomalyInvestigationRequestData

        public init(data: Datadog.TimeseriesAnomalyInvestigationRequestData) {
            self.data = data
        }
    }
}
