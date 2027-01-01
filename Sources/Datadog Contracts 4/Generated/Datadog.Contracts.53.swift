public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hamr: Hamr.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.HamrOrgConnectionResponse
            func create(_ request: DatadogContracts4.V2.Hamr.Request.Create) async throws(Datadog.Failure) -> Datadog.HamrOrgConnectionResponse
        }
    }
}

extension DatadogContracts4.V2.Hamr: HTTP.Interface {}

extension DatadogContracts4.V2.Hamr.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/hamr"
    }
}

extension DatadogContracts4.V2.Hamr.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/hamr"
        HTTP.Body.json(DatadogContracts4.V2.Hamr.Request.Create.self)
    }
}

extension DatadogContracts4.V2.Hamr {
    public enum Request {}
}

extension DatadogContracts4.V2.Hamr.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.HamrOrgConnectionDataRequest

        public init(data: Datadog.HamrOrgConnectionDataRequest) {
            self.data = data
        }
    }
}
