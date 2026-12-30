public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts19.V2.SiemHistoricalDetections.Histsignals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Search.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsListResponse
        }
    }
}

extension DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Search: HTTP.Interface {}

extension DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/siem-historical-detections/histsignals/search"
        HTTP.Body.json(DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Search {
    public enum RequestValues {}
}

extension DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.SecurityMonitoringSignalListRequestFilter?
        public var page: Datadog.SecurityMonitoringSignalListRequestPage?
        public var sort: String?

        public init(filter: Datadog.SecurityMonitoringSignalListRequestFilter? = nil, page: Datadog.SecurityMonitoringSignalListRequestPage? = nil, sort: String? = nil) {
            self.filter = filter
            self.page = page
            self.sort = sort
        }
    }
}
