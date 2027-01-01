public import Datadog_Types
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.ErrorTracking.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignee: Assignee.Interface, Sendable {
        public protocol Interface {
            func replace(issueId: String, _ request: DatadogContracts3.V2.ErrorTracking.Issues.Assignee.Request.Replace) async throws(Datadog.Failure) -> Datadog.IssueResponse
            func delete(issueId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Assignee: HTTP.Interface {}

extension DatadogContracts3.V2.ErrorTracking.Issues.Assignee.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/error-tracking/issues"
        \.issueId
        "assignee"
        HTTP.Body.json(DatadogContracts3.V2.ErrorTracking.Issues.Assignee.Request.Replace.self)
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Assignee.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/error-tracking/issues"
        \.issueId
        "assignee"
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Assignee {
    public enum Request {}
}

extension DatadogContracts3.V2.ErrorTracking.Issues.Assignee.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IssueUpdateAssigneeRequestData

        public init(data: Datadog.IssueUpdateAssigneeRequestData) {
            self.data = data
        }
    }
}
