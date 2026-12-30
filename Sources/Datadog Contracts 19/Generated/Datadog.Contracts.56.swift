import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var revisions: DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions { get }
            func update(rulesetName: String, _ request: DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Request.Update) async throws(Datadog.Failure) -> Datadog.CustomRuleResponse
            func get(rulesetName: String, ruleName: String) async throws(Datadog.Failure) -> Datadog.CustomRuleResponse
            func delete(rulesetName: String, ruleName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules: HTTP.Interface {}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/static-analysis/custom/rulesets"
        \.rulesetName
        "rules"
        HTTP.Body.json(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Request.Update.self)
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/custom/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/static-analysis/custom/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules {
    public enum Request {}
}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("_authentication_token")
        public var authenticationToken: String?
        public var data: Datadog.CustomRuleRequestData?

        public init(authenticationToken: String? = nil, data: Datadog.CustomRuleRequestData? = nil) {
            self.authenticationToken = authenticationToken
            self.data = data
        }
    }
}
