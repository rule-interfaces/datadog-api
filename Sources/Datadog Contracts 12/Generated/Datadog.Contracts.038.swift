public import Datadog_Types
public import Datadog_Types_14
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revert: Revert.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                rulesetName: String,
                ruleName: String,
                _ request: DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis/custom/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
        "revisions/revert"
        HTTP.Body.json(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RevertCustomRuleRevisionRequestData?

        public init(data: Datadog.RevertCustomRuleRevisionRequestData? = nil) {
            self.data = data
        }
    }
}
