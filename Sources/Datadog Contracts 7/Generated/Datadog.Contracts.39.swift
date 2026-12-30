public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.DeploymentGates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func get(gateId: String) async throws(Datadog.Failure) -> Datadog.DeploymentGateRulesResponse
            func create(gateId: String, _ request: DatadogContracts7.V2.DeploymentGates.Rules.Request.Create) async throws(Datadog.Failure) -> Datadog.DeploymentRuleResponse
            func get(gateId: String, id: String) async throws(Datadog.Failure) -> Datadog.DeploymentRuleResponse
            func replace(gateId: String, id: String, _ request: DatadogContracts7.V2.DeploymentGates.Rules.Request.Replace) async throws(Datadog.Failure) -> Datadog.DeploymentRuleResponse
            func delete(gateId: String, id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts7.V2.DeploymentGates.Rules: HTTP.Interface {}

extension DatadogContracts7.V2.DeploymentGates.Rules.GetGateId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/deployment_gates/evaluations/rules")
        "api/v2/deployment_gates"
        \.gateId
        "rules"
    }
}

extension DatadogContracts7.V2.DeploymentGates.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/deployment_gates"
        \.gateId
        "rules"
        HTTP.Body.json(DatadogContracts7.V2.DeploymentGates.Rules.Request.Create.self)
    }
}

extension DatadogContracts7.V2.DeploymentGates.Rules.GetGateIdId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/deployment_gates"
        \.gateId
        "rules"
        \.id
    }
}

extension DatadogContracts7.V2.DeploymentGates.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/deployment_gates"
        \.gateId
        "rules"
        \.id
        HTTP.Body.json(DatadogContracts7.V2.DeploymentGates.Rules.Request.Replace.self)
    }
}

extension DatadogContracts7.V2.DeploymentGates.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/deployment_gates"
        \.gateId
        "rules"
        \.id
    }
}

extension DatadogContracts7.V2.DeploymentGates.Rules {
    public enum Request {}
}

extension DatadogContracts7.V2.DeploymentGates.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateDeploymentRuleParamsData?

        public init(data: Datadog.CreateDeploymentRuleParamsData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.DeploymentGates.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateDeploymentRuleParamsData

        public init(data: Datadog.UpdateDeploymentRuleParamsData) {
            self.data = data
        }
    }
}
