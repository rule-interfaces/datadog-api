public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts15.V2.Monitor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.MonitorConfigPolicyListResponse
            func create(_ request: DatadogContracts15.V2.Monitor.Policy.Request.Create) async throws(Datadog.Failure) -> Datadog.MonitorConfigPolicyResponse
            func get(policyId: String) async throws(Datadog.Failure) -> Datadog.MonitorConfigPolicyResponse
            func update(policyId: String, _ request: DatadogContracts15.V2.Monitor.Policy.Request.Update) async throws(Datadog.Failure) -> Datadog.MonitorConfigPolicyResponse
            func delete(policyId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.Monitor.Policy: HTTP.Interface {}

extension DatadogContracts15.V2.Monitor.Policy.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/monitor/policy"
    }
}

extension DatadogContracts15.V2.Monitor.Policy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/monitor/policy"
        HTTP.Body.json(DatadogContracts15.V2.Monitor.Policy.Request.Create.self)
    }
}

extension DatadogContracts15.V2.Monitor.Policy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/monitor/policy"
        \.policyId
    }
}

extension DatadogContracts15.V2.Monitor.Policy.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/monitor/policy"
        \.policyId
        HTTP.Body.json(DatadogContracts15.V2.Monitor.Policy.Request.Update.self)
    }
}

extension DatadogContracts15.V2.Monitor.Policy.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/monitor/policy"
        \.policyId
    }
}

extension DatadogContracts15.V2.Monitor.Policy {
    public enum Request {}
}

extension DatadogContracts15.V2.Monitor.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorConfigPolicyCreateData

        public init(data: Datadog.MonitorConfigPolicyCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.Monitor.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorConfigPolicyEditData

        public init(data: Datadog.MonitorConfigPolicyEditData) {
            self.data = data
        }
    }
}
