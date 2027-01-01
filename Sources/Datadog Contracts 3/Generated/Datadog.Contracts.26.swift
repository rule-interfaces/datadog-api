public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainAllowlist: DomainAllowlist.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.DomainAllowlistResponse
            func update(_ request: DatadogContracts3.V2.DomainAllowlist.Request.Update) async throws(Datadog.Failure) -> Datadog.DomainAllowlistResponse
        }
    }
}

extension DatadogContracts3.V2.DomainAllowlist: HTTP.Interface {}

extension DatadogContracts3.V2.DomainAllowlist.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/domain_allowlist"
    }
}

extension DatadogContracts3.V2.DomainAllowlist.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/domain_allowlist"
        HTTP.Body.json(DatadogContracts3.V2.DomainAllowlist.Request.Update.self)
    }
}

extension DatadogContracts3.V2.DomainAllowlist {
    public enum Request {}
}

extension DatadogContracts3.V2.DomainAllowlist.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DomainAllowlist

        public init(data: Datadog.DomainAllowlist) {
            self.data = data
        }
    }
}
