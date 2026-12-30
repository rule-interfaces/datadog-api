public import Datadog_Types
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.ErrorTracking.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TeamOwners: TeamOwners.Interface, Sendable {
        public protocol Interface {
            func create(issueId: String, _ request: DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners.Request.Create) async throws(Datadog.Failure) -> Datadog.IssueResponse
            func delete(issueId: String, teamId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners: HTTP.Interface {}

extension DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/error-tracking/issues"
        \.issueId
        "team_owners"
        HTTP.Body.json(DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners.Request.Create.self)
    }
}

extension DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/error-tracking/issues"
        \.issueId
        "team_owners"
        \.teamId
    }
}

extension DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners {
    public enum Request {}
}

extension DatadogContracts7.V2.ErrorTracking.Issues.TeamOwners.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IssueAddTeamOwnerRequestData

        public init(data: Datadog.IssueAddTeamOwnerRequestData) {
            self.data = data
        }
    }
}
