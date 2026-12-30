public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpAllowlist: IpAllowlist.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.IPAllowlistResponse
            func update(_ request: DatadogContracts13.V2.IpAllowlist.Request.Update) async throws(Datadog.Failure) -> Datadog.IPAllowlistResponse
        }
    }
}

extension DatadogContracts13.V2.IpAllowlist: HTTP.Interface {}

extension DatadogContracts13.V2.IpAllowlist.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/ip_allowlist"
    }
}

extension DatadogContracts13.V2.IpAllowlist.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/ip_allowlist"
        HTTP.Body.json(DatadogContracts13.V2.IpAllowlist.Request.Update.self)
    }
}

extension DatadogContracts13.V2.IpAllowlist {
    public enum Request {}
}

extension DatadogContracts13.V2.IpAllowlist.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IPAllowlistData

        public init(data: Datadog.IPAllowlistData) {
            self.data = data
        }
    }
}
