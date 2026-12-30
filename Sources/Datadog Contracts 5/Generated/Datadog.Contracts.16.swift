public import Datadog_Types
public import Datadog_Types_12
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.CasesValue.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct JiraIssues: JiraIssues.Interface, Sendable {
        public protocol Interface {
            func create(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Request.Create) async throws(Datadog.Failure)
            func update(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Request.Update) async throws(Datadog.Failure)
            func delete(caseId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Relationships.JiraIssues: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "relationships/jira_issues"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Request.Create.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/cases"
        \.caseId
        "relationships/jira_issues"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Request.Update.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cases"
        \.caseId
        "relationships/jira_issues"
    }
}

extension DatadogContracts5.V2.CasesValue.Relationships.JiraIssues {
    public enum Request {}
}

extension DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.JiraIssueCreateData

        public init(data: Datadog.JiraIssueCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Relationships.JiraIssues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.JiraIssueLinkData

        public init(data: Datadog.JiraIssueLinkData) {
            self.data = data
        }
    }
}
