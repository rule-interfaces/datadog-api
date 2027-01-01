import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.StaticAnalysis.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rulesets: Rulesets.Interface, Sendable {
        public protocol Interface {
            var rules: DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules { get }
            func list(_ query: DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.AiCustomRulesetsResponse
            func create(_ request: DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Request.Create) async throws(Datadog.Failure) -> Datadog.AiCustomRulesetResponse
            func get(rulesetName: String) async throws(Datadog.Failure) -> Datadog.AiCustomRulesetResponse
            func update(rulesetName: String, _ request: DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Request.Update) async throws(Datadog.Failure)
            func delete(rulesetName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/ai/rulesets"
        HTTP.Query.form(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis/ai/rulesets"
        HTTP.Body.json(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Request.Create.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/ai/rulesets"
        \.rulesetName
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/static-analysis/ai/rulesets"
        \.rulesetName
        HTTP.Body.json(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Request.Update.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/static-analysis/ai/rulesets"
        \.rulesetName
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets {
    public enum Request {}
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(pageOffset: Int64? = nil, pageLimit: Int64? = nil) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiCustomRulesetRequestData?

        public init(data: Datadog.AiCustomRulesetRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiCustomRulesetUpdateData?

        public init(data: Datadog.AiCustomRulesetUpdateData? = nil) {
            self.data = data
        }
    }
}
