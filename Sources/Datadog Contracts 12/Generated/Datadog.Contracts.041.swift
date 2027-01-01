public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.StaticAnalysis.Custom {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rulesets: Rulesets.Interface, Sendable {
        public protocol Interface {
            var rules: DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules { get }
            func list() async throws(Datadog.Failure) -> Datadog.CustomRulesetListResponse
            func replace(_ request: DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Request.Replace) async throws(Datadog.Failure) -> Datadog.CustomRulesetResponse
            func get(rulesetName: String) async throws(Datadog.Failure) -> Datadog.CustomRulesetResponse
            func update(rulesetName: String, _ request: DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Request.Update) async throws(Datadog.Failure) -> Datadog.CustomRulesetResponse
            func delete(rulesetName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/custom/rulesets"
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/static-analysis/custom/rulesets"
        HTTP.Body.json(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Request.Replace.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/custom/rulesets"
        \.rulesetName
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/static-analysis/custom/rulesets"
        \.rulesetName
        HTTP.Body.json(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Request.Update.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/static-analysis/custom/rulesets"
        \.rulesetName
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets {
    public enum Request {}
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomRulesetRequestData?

        public init(data: Datadog.CustomRulesetRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomRulesetRequestData?

        public init(data: Datadog.CustomRulesetRequestData? = nil) {
            self.data = data
        }
    }
}
