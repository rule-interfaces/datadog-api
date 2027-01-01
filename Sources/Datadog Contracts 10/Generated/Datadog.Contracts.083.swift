public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LinearIssues: LinearIssues.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.Security.Findings.LinearIssues.Request.Create) async throws(Datadog.Failure) -> Datadog.FindingCaseResponseArray
            func update(_ request: DatadogContracts10.V2.Security.Findings.LinearIssues.Request.Update) async throws(Datadog.Failure) -> Datadog.FindingCaseResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.LinearIssues: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.LinearIssues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/linear_issues"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.LinearIssues.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.LinearIssues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security/findings/linear_issues"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.LinearIssues.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.LinearIssues {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Findings.LinearIssues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CreateLinearIssueRequestData]

        public init(data: [Datadog.CreateLinearIssueRequestData]) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.LinearIssues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AttachLinearIssueRequestData

        public init(data: Datadog.AttachLinearIssueRequestData) {
            self.data = data
        }
    }
}
