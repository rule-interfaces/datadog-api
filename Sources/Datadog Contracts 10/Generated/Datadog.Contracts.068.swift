public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignee: Assignee.Interface, Sendable {
        public protocol Interface {
            func update(_ request: DatadogContracts10.V2.Security.Findings.Assignee.Request.Update) async throws(Datadog.Failure) -> Datadog.AssigneeResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.Assignee: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.Assignee.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security/findings/assignee"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.Assignee.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Assignee {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Findings.Assignee.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AssigneeRequestData

        public init(data: Datadog.AssigneeRequestData) {
            self.data = data
        }
    }
}
