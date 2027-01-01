public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts10.V2.Security.Findings.Search.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.ListSecurityFindingsResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.Search: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/search"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Search {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Security.Findings.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityFindingsSearchRequestData?

        public init(data: Datadog.SecurityFindingsSearchRequestData? = nil) {
            self.data = data
        }
    }
}
