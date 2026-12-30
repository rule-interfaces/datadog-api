public import Datadog_Types
public import Datadog_Types_14
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts19.V2.Slo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Report: Report.Interface, Sendable {
        public protocol Interface {
            var download: DatadogContracts19.V2.Slo.Report.Download { get }
            var status: DatadogContracts19.V2.Slo.Report.Status { get }
            func create(_ request: DatadogContracts19.V2.Slo.Report.Request.Create) async throws(Datadog.Failure) -> Datadog.SLOReportPostResponse
        }
    }
}

extension DatadogContracts19.V2.Slo.Report: HTTP.Interface {}

extension DatadogContracts19.V2.Slo.Report.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/slo/report"
        HTTP.Body.json(DatadogContracts19.V2.Slo.Report.Request.Create.self)
    }
}

extension DatadogContracts19.V2.Slo.Report {
    public enum Request {}
}

extension DatadogContracts19.V2.Slo.Report.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SloReportCreateRequestData

        public init(data: Datadog.SloReportCreateRequestData) {
            self.data = data
        }
    }
}
