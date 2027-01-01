public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Severity: Severity.Interface, Sendable {
        public protocol Interface {
            func update(_ request: DatadogContracts10.V2.Security.Findings.Severity.Request.Update) async throws(Datadog.Failure) -> Datadog.SeverityOverrideResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.Severity: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.Severity.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security/findings/severity"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.Severity.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Severity {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Findings.Severity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SeverityOverrideRequestData

        public init(data: Datadog.SeverityOverrideRequestData) {
            self.data = data
        }
    }
}
