public import Coder
public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_24
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Jira {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssueTemplates: IssueTemplates.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.JiraIssueTemplatesResponse
            func create(_ request: DatadogContracts12.V2.Integration.Jira.IssueTemplates.Request.Create) async throws(Datadog.Failure) -> Datadog.JiraIssueTemplateResponse
            func get(issueTemplateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.JiraIssueTemplateResponse
            func update(
                issueTemplateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts12.V2.Integration.Jira.IssueTemplates.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.JiraIssueTemplateResponse
            func delete(issueTemplateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Jira.IssueTemplates: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Jira.IssueTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/jira/issue-templates"
    }
}

extension DatadogContracts12.V2.Integration.Jira.IssueTemplates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/jira/issue-templates"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Jira.IssueTemplates.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Jira.IssueTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/jira/issue-templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts12.V2.Integration.Jira.IssueTemplates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/jira/issue-templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts12.V2.Integration.Jira.IssueTemplates.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.Jira.IssueTemplates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/jira/issue-templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts12.V2.Integration.Jira.IssueTemplates {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Jira.IssueTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.JiraIssueTemplateCreateRequestData?

        public init(data: Datadog.JiraIssueTemplateCreateRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Jira.IssueTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.JiraIssueTemplateUpdateRequestData

        public init(data: Datadog.JiraIssueTemplateUpdateRequestData) {
            self.data = data
        }
    }
}
