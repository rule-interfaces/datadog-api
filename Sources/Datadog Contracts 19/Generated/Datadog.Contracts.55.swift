import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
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

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revisions: Revisions.Interface, Sendable {
        public protocol Interface {
            var revert: DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert { get }
            func list(
                rulesetName: String,
                ruleName: String,
                _ query: DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.CustomRuleRevisionsResponse
            func replace(rulesetName: String, ruleName: String, _ request: DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Request.Replace) async throws(Datadog.Failure)
            func get(rulesetName: String, ruleName: String, id: String) async throws(Datadog.Failure) -> Datadog.CustomRuleRevisionResponse
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions: HTTP.Interface {}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/custom/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
        "revisions"
        HTTP.Query.form(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Request.ListQuery.self)
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/static-analysis/custom/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
        "revisions"
        HTTP.Body.json(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Request.Replace.self)
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/custom/rulesets"
        \.rulesetName
        "rules"
        \.ruleName
        "revisions"
        \.id
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions {
    public enum Request {}
}

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Request {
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

extension DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("_authentication_token")
        public var authenticationToken: String?
        public var data: Datadog.CustomRuleRevisionRequestData?

        public init(authenticationToken: String? = nil, data: Datadog.CustomRuleRevisionRequestData? = nil) {
            self.authenticationToken = authenticationToken
            self.data = data
        }
    }
}
