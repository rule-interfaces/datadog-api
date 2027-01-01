public import Datadog_Types
public import Datadog_Types_12
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.ErrorTracking.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct State: State.Interface, Sendable {
        public protocol Interface {
            func replace(issueId: String, _ request: DatadogContracts3.V2.ErrorTracking.Issues.State.Request.Replace) async throws(Datadog.Failure) -> Datadog.IssueResponse
        }
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.State: HTTP.Interface {}

extension DatadogContracts3.V2.ErrorTracking.Issues.State.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/error-tracking/issues"
        \.issueId
        "state"
        HTTP.Body.json(DatadogContracts3.V2.ErrorTracking.Issues.State.Request.Replace.self)
    }
}

extension DatadogContracts3.V2.ErrorTracking.Issues.State {
    public enum Request {}
}

extension DatadogContracts3.V2.ErrorTracking.Issues.State.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IssueUpdateStateRequestData

        public init(data: Datadog.IssueUpdateStateRequestData) {
            self.data = data
        }
    }
}
