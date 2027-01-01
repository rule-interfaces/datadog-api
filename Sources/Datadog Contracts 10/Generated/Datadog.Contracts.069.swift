public import Datadog_Types
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Security.Findings.Automation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultInboxRules: DefaultInboxRules.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.DefaultInboxRulesResponse
            func get(ruleId: String) async throws(Datadog.Failure) -> Datadog.DefaultInboxRuleResponse
            func disable(ruleId: String) async throws(Datadog.Failure) -> Datadog.DefaultInboxRuleResponse
            func enable(ruleId: String) async throws(Datadog.Failure) -> Datadog.DefaultInboxRuleResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/findings/automation/default_inbox_rules"
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/findings/automation/default_inbox_rules"
        \.ruleId
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/automation/default_inbox_rules"
        \.ruleId
        "disable"
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.DefaultInboxRules.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/automation/default_inbox_rules"
        \.ruleId
        "enable"
    }
}
