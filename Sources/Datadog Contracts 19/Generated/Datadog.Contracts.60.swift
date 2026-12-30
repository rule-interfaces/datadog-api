import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_23
public import Datadog_Types_24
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

extension DatadogContracts19.V2.StaticAnalysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rulesets: Rulesets.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts19.V2.StaticAnalysis.Rulesets.Request.Create) async throws(Datadog.Failure) -> Datadog.GetMultipleRulesetsResponse
            func get(rulesetName: String, _ query: DatadogContracts19.V2.StaticAnalysis.Rulesets.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.SastRulesetResponse
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Rulesets: HTTP.Interface {}

extension DatadogContracts19.V2.StaticAnalysis.Rulesets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis/rulesets"
        HTTP.Body.json(DatadogContracts19.V2.StaticAnalysis.Rulesets.Request.Create.self)
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Rulesets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/rulesets"
        \.rulesetName
        HTTP.Query.form(DatadogContracts19.V2.StaticAnalysis.Rulesets.Request.GetQuery.self)
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Rulesets {
    public enum Request {}
}

extension DatadogContracts19.V2.StaticAnalysis.Rulesets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("_authentication_token")
        public var authenticationToken: String?
        public var data: Datadog.GetMultipleRulesetsRequestData?

        public init(authenticationToken: String? = nil, data: Datadog.GetMultipleRulesetsRequestData? = nil) {
            self.authenticationToken = authenticationToken
            self.data = data
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Rulesets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeTests: Bool?
        public var includeTestingRules: Bool?

        public init(includeTests: Bool? = nil, includeTestingRules: Bool? = nil) {
            self.includeTests = includeTests
            self.includeTestingRules = includeTestingRules
        }
    }
}
