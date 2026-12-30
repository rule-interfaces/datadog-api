public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2.Rum.Recover {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts18.V2.Rum.Recover.Count.Request.Create) async throws(Datadog.Failure) -> Datadog.RUMRecoveryCountResponse
        }
    }
}

extension DatadogContracts18.V2.Rum.Recover.Count: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Recover.Count.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/recover/count"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Recover.Count.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Rum.Recover.Count {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Recover.Count.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRecoveryCountRequestData

        public init(data: Datadog.RUMRecoveryCountRequestData) {
            self.data = data
        }
    }
}
