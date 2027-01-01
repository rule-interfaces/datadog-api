public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.StaticAnalysis.Codegen {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rulesets: Rulesets.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.SastRulesetsResponse
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Codegen.Rulesets: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysis.Codegen.Rulesets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/codegen/rulesets"
    }
}
