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
    public struct JiraIssues: JiraIssues.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.Security.Findings.JiraIssues.Request.Create) async throws(Datadog.Failure) -> Datadog.FindingCaseResponseArray
            func update(_ request: DatadogContracts10.V2.Security.Findings.JiraIssues.Request.Update) async throws(Datadog.Failure) -> Datadog.FindingCaseResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.JiraIssues: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.JiraIssues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/jira_issues"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.JiraIssues.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.JiraIssues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security/findings/jira_issues"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.JiraIssues.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.JiraIssues {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Findings.JiraIssues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CreateJiraIssueRequestData]

        public init(data: [Datadog.CreateJiraIssueRequestData]) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.JiraIssues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AttachJiraIssueRequestData?

        public init(data: Datadog.AttachJiraIssueRequestData? = nil) {
            self.data = data
        }
    }
}
