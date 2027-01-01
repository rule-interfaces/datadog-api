import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_15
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

extension DatadogContracts10.V2.Scorecard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Scorecard.Rules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListRulesResponse
            func create(_ request: DatadogContracts10.V2.Scorecard.Rules.Request.Create) async throws(Datadog.Failure) -> Datadog.CreateRuleResponse
            func update(ruleId: String, _ request: DatadogContracts10.V2.Scorecard.Rules.Request.Update) async throws(Datadog.Failure) -> Datadog.UpdateRuleResponse
            func delete(ruleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Scorecard.Rules: HTTP.Interface {}

extension DatadogContracts10.V2.Scorecard.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/scorecard/rules"
        HTTP.Query.form(DatadogContracts10.V2.Scorecard.Rules.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Scorecard.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/scorecard/rules"
        HTTP.Body.json(DatadogContracts10.V2.Scorecard.Rules.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Scorecard.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/scorecard/rules"
        \.ruleId
        HTTP.Body.json(DatadogContracts10.V2.Scorecard.Rules.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Scorecard.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/scorecard/rules"
        \.ruleId
    }
}

extension DatadogContracts10.V2.Scorecard.Rules {
    public enum Request {}
}

extension DatadogContracts10.V2.Scorecard.Rules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var include: String?
        @Named("filter[rule][id]")
        public var filterRuleId: String?
        @Named("filter[rule][enabled]")
        public var filterRuleEnabled: Bool?
        @Named("filter[rule][custom]")
        public var filterRuleCustom: Bool?
        @Named("filter[rule][name]")
        public var filterRuleName: String?
        @Named("filter[rule][description]")
        public var filterRuleDescription: String?
        @Named("fields[rule]")
        public var fieldsRule: String?
        @Named("fields[scorecard]")
        public var fieldsScorecard: String?

        public init(
            pageSize: Int64? = nil,
            pageOffset: Int64? = nil,
            include: String? = nil,
            filterRuleId: String? = nil,
            filterRuleEnabled: Bool? = nil,
            filterRuleCustom: Bool? = nil,
            filterRuleName: String? = nil,
            filterRuleDescription: String? = nil,
            fieldsRule: String? = nil,
            fieldsScorecard: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageOffset = pageOffset
            self.include = include
            self.filterRuleId = filterRuleId
            self.filterRuleEnabled = filterRuleEnabled
            self.filterRuleCustom = filterRuleCustom
            self.filterRuleName = filterRuleName
            self.filterRuleDescription = filterRuleDescription
            self.fieldsRule = fieldsRule
            self.fieldsScorecard = fieldsScorecard
        }
    }
}

extension DatadogContracts10.V2.Scorecard.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateRuleRequestData?

        public init(data: Datadog.CreateRuleRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Scorecard.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateRuleRequestData?

        public init(data: Datadog.UpdateRuleRequestData? = nil) {
            self.data = data
        }
    }
}
