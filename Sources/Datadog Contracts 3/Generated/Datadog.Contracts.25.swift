public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnonymizeUsers: AnonymizeUsers.Interface, Sendable {
        public protocol Interface {
            func replace(_ request: DatadogContracts3.V2.AnonymizeUsers.Request.Replace) async throws(Datadog.Failure) -> Datadog.AnonymizeUsersResponse
        }
    }
}

extension DatadogContracts3.V2.AnonymizeUsers: HTTP.Interface {}

extension DatadogContracts3.V2.AnonymizeUsers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/anonymize_users"
        HTTP.Body.json(DatadogContracts3.V2.AnonymizeUsers.Request.Replace.self)
    }
}

extension DatadogContracts3.V2.AnonymizeUsers {
    public enum Request {}
}

extension DatadogContracts3.V2.AnonymizeUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AnonymizeUsersRequestData

        public init(data: Datadog.AnonymizeUsersRequestData) {
            self.data = data
        }
    }
}
