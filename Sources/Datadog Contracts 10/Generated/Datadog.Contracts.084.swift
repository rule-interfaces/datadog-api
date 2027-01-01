public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mute: Mute.Interface, Sendable {
        public protocol Interface {
            func update(_ request: DatadogContracts10.V2.Security.Findings.Mute.Request.Update) async throws(Datadog.Failure) -> Datadog.MuteFindingsResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.Mute: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.Mute.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security/findings/mute"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.Mute.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Mute {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Findings.Mute.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MuteFindingsRequestData

        public init(data: Datadog.MuteFindingsRequestData) {
            self.data = data
        }
    }
}
