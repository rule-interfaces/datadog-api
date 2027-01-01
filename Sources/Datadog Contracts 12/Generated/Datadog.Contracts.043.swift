public import Datadog_Types
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.StaticAnalysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultRulesets: DefaultRulesets.Interface, Sendable {
        public protocol Interface {
            func get(language: String) async throws(Datadog.Failure) -> Datadog.DefaultRulesetsPerLanguageResponse
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.DefaultRulesets: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysis.DefaultRulesets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/default-rulesets"
        \.language
    }
}
