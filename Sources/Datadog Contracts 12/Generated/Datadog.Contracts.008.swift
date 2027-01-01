public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension DatadogContracts12.V2.Slo.Report {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(reportId: String) async throws(Datadog.Failure) -> String
        }
    }
}

extension DatadogContracts12.V2.Slo.Report.Download: HTTP.Interface {}

extension DatadogContracts12.V2.Slo.Report.Download.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/slo/report"
        \.reportId
        "download"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Datadog.Failure.refusal)
    }
}
