public import Datadog_Types
public import Datadog_Types_19
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts9.V2.Governance.TagRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Score: Score.Interface, Sendable {
        public protocol Interface {
            func get(ruleId: String, _ query: DatadogContracts9.V2.Governance.TagRules.Score.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.TagRuleScoreResponse
        }
    }
}

extension DatadogContracts9.V2.Governance.TagRules.Score: HTTP.Interface {}

extension DatadogContracts9.V2.Governance.TagRules.Score.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/tag_rules"
        \.ruleId
        "score"
        HTTP.Query.form(DatadogContracts9.V2.Governance.TagRules.Score.Request.GetQuery.self)
    }
}

extension DatadogContracts9.V2.Governance.TagRules.Score {
    public enum Request {}
}

extension DatadogContracts9.V2.Governance.TagRules.Score.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var tsStart: Int64?
        public var tsEnd: Int64?

        public init(tsStart: Int64? = nil, tsEnd: Int64? = nil) {
            self.tsStart = tsStart
            self.tsEnd = tsEnd
        }
    }
}
