public import Byte
public import Datadog_Types
public import Datadog_Types_14
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkExport: BulkExport.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts11.V2.SecurityMonitoring.Rules.BulkExport.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> [Byte]
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.BulkExport: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.BulkExport.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules/bulk_export"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/zip"))
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Rules.BulkExport.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "zip"), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.BulkExport {
    public enum RequestValues {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.BulkExport.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringRuleBulkExportData

        public init(data: Datadog.SecurityMonitoringRuleBulkExportData) {
            self.data = data
        }
    }
}
