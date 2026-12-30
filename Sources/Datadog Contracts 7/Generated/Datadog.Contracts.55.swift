public import Datadog_Types
public import Datadog_Types_12
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.ErrorTracking.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunctionQuery,
                _ request: DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.IssuesSearchResponse
        }
    }
}

extension DatadogContracts7.V2.ErrorTracking.Issues.Search: HTTP.Interface {}

extension DatadogContracts7.V2.ErrorTracking.Issues.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/error-tracking/issues/search"
        HTTP.Query.form(DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts7.V2.ErrorTracking.Issues.Search {
    public enum RequestValues {}
}

extension DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunctionQuery.Include>?

        public init(include: Datadog.Joined<DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunctionQuery.Include>? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IssuesSearchRequestData

        public init(data: Datadog.IssuesSearchRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunctionQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts7.V2.ErrorTracking.Issues.Search.RequestValues.CallAsFunctionQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case issue
        case issueAssignee = "issue.assignee"
        case issueBitsInvestigation = "issue.bits_investigation"
        case issueCase = "issue.case"
        case issueImpactedSessions = "issue.impacted_sessions"
        case issueImpactedUsers = "issue.impacted_users"
        case issuePullRequests = "issue.pull_requests"
        case issueTeamOwners = "issue.team_owners"
        case issueWatches = "issue.watches"
    }
}
