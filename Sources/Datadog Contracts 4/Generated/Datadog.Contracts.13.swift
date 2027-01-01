public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConfigPolicies: ConfigPolicies.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.FleetConfigPoliciesV2Response
            func create(_ request: DatadogContracts4.V2.Fleet.ConfigPolicies.Request.Create) async throws(Datadog.Failure) -> Datadog.FleetConfigPolicyV2WriteResponse
            func get(id: String) async throws(Datadog.Failure) -> Datadog.FleetConfigPolicyV2Response
            func replace(id: String, _ request: DatadogContracts4.V2.Fleet.ConfigPolicies.Request.Replace) async throws(Datadog.Failure) -> Datadog.FleetConfigPolicyV2WriteResponse
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts4.V2.Fleet.ConfigPolicies: HTTP.Interface {}

extension DatadogContracts4.V2.Fleet.ConfigPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/config_policies"
    }
}

extension DatadogContracts4.V2.Fleet.ConfigPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/fleet/config_policies"
        HTTP.Body.json(DatadogContracts4.V2.Fleet.ConfigPolicies.Request.Create.self)
    }
}

extension DatadogContracts4.V2.Fleet.ConfigPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/config_policies"
        \.id
    }
}

extension DatadogContracts4.V2.Fleet.ConfigPolicies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/fleet/config_policies"
        \.id
        HTTP.Body.json(DatadogContracts4.V2.Fleet.ConfigPolicies.Request.Replace.self)
    }
}

extension DatadogContracts4.V2.Fleet.ConfigPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/fleet/config_policies"
        \.id
    }
}

extension DatadogContracts4.V2.Fleet.ConfigPolicies {
    public enum Request {}
}

extension DatadogContracts4.V2.Fleet.ConfigPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetConfigPolicyV2CreateData

        public init(data: Datadog.FleetConfigPolicyV2CreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.Fleet.ConfigPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetConfigPolicyV2UpdateData

        public init(data: Datadog.FleetConfigPolicyV2UpdateData) {
            self.data = data
        }
    }
}
