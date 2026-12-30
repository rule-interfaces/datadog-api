public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.CasesValue.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Datadog.Failure) -> Datadog.AutomationRulesResponse
            func create(projectId: String, _ request: DatadogContracts5.V2.CasesValue.Projects.Rules.Request.Create) async throws(Datadog.Failure) -> Datadog.AutomationRuleResponse
            func get(projectId: String, ruleId: String) async throws(Datadog.Failure) -> Datadog.AutomationRuleResponse
            func replace(projectId: String, ruleId: String, _ request: DatadogContracts5.V2.CasesValue.Projects.Rules.Request.Replace) async throws(Datadog.Failure) -> Datadog.AutomationRuleResponse
            func delete(projectId: String, ruleId: String) async throws(Datadog.Failure)
            func disable(projectId: String, ruleId: String) async throws(Datadog.Failure) -> Datadog.AutomationRuleResponse
            func enable(projectId: String, ruleId: String) async throws(Datadog.Failure) -> Datadog.AutomationRuleResponse
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Rules: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.Projects.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/projects"
        \.projectId
        "rules"
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/projects"
        \.projectId
        "rules"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Projects.Rules.Request.Create.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/projects"
        \.projectId
        "rules"
        \.ruleId
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cases/projects"
        \.projectId
        "rules"
        \.ruleId
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Projects.Rules.Request.Replace.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cases/projects"
        \.projectId
        "rules"
        \.ruleId
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Rules.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/projects"
        \.projectId
        "rules"
        \.ruleId
        "disable"
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Rules.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/projects"
        \.projectId
        "rules"
        \.ruleId
        "enable"
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Rules {
    public enum Request {}
}

extension DatadogContracts5.V2.CasesValue.Projects.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AutomationRuleCreate

        public init(data: Datadog.AutomationRuleCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AutomationRuleUpdate

        public init(data: Datadog.AutomationRuleUpdate) {
            self.data = data
        }
    }
}
