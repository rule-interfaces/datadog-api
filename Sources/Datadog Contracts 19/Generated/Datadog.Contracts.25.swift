public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts19.V2.Slo.Report {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(reportId: String) async throws(Datadog.Failure) -> Datadog.SLOReportStatusGetResponse
        }
    }
}

extension DatadogContracts19.V2.Slo.Report.Status: HTTP.Interface {}

extension DatadogContracts19.V2.Slo.Report.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/slo/report"
        \.reportId
        "status"
    }
}
