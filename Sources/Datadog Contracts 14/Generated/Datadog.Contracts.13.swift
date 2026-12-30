public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func get(userId: String) async throws(Datadog.Failure) -> Datadog.RestrictionQueryListResponse
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.User: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Config.RestrictionQueries.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/restriction_queries/user"
        \.userId
    }
}
