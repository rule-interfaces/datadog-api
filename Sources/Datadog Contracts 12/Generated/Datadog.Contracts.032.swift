import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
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

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revisions: Revisions.Interface, Sendable {
        public protocol Interface {
            func list(
                rulesetName: String,
                ruleName: String,
                _ query: DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.AiCustomRuleRevisionsResponse
            func create(rulesetName: String, ruleName: String, _ request: DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Request.Create) async throws(Datadog.Failure)
            func get(rulesetName: String, ruleName: String, id: String) async throws(Datadog.Failure) -> Datadog.AiCustomRuleRevisionResponse
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/ai/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
        "revisions"
        HTTP.Query.form(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis/ai/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
        "revisions"
        HTTP.Body.json(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Request.Create.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/ai/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
        "revisions"
        \.id
    }
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions {
    public enum Request {}
}

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Request {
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

extension DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiCustomRuleRevisionRequestData?

        public init(data: Datadog.AiCustomRuleRevisionRequestData? = nil) {
            self.data = data
        }
    }
}
