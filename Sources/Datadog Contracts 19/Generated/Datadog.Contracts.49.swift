public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var revisions: DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions { get }
            func create(rulesetName: String, _ request: DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Request.Create) async throws(Datadog.Failure) -> Datadog.AiCustomRuleResponse
            func get(rulesetName: String, ruleName: String) async throws(Datadog.Failure) -> Datadog.AiCustomRuleResponse
            func delete(rulesetName: String, ruleName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules: HTTP.Interface {}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis/ai/rulesets"
        \.rulesetName
        "rules"
        HTTP.Body.json(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Request.Create.self)
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/ai/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/static-analysis/ai/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules {
    public enum Request {}
}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiCustomRuleRequestData?

        public init(data: Datadog.AiCustomRuleRequestData? = nil) {
            self.data = data
        }
    }
}
