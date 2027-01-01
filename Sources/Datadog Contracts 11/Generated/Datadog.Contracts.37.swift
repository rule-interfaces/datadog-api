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

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Convert {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Bulk.Request.Create) async throws(Datadog.Failure) -> [Byte]
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Bulk: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules/convert/bulk"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/zip"))
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Bulk.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "zip"), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Bulk {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringRuleConvertBulkData

        public init(data: Datadog.SecurityMonitoringRuleConvertBulkData) {
            self.data = data
        }
    }
}
