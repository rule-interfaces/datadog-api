public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts17.V2.Reporting.Dataset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            func list(datasetId: String) async throws(Datadog.Failure) -> Datadog.DatasetReportScheduleListResponse
        }
    }
}

extension DatadogContracts17.V2.Reporting.Dataset.Schedules: HTTP.Interface {}

extension DatadogContracts17.V2.Reporting.Dataset.Schedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/reporting/dataset"
        \.datasetId
        "schedules"
    }
}
