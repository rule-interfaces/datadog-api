import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Scorecard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scores: Scores.Interface, Sendable {
        public protocol Interface {
            func get(aggregation: String, _ query: DatadogContracts10.V2.Scorecard.Scores.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.ListScorecardScoresResponse
        }
    }
}

extension DatadogContracts10.V2.Scorecard.Scores: HTTP.Interface {}

extension DatadogContracts10.V2.Scorecard.Scores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/scorecard/scores"
        \.aggregation
        HTTP.Query.form(DatadogContracts10.V2.Scorecard.Scores.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Scorecard.Scores {
    public enum Request {}
}

extension DatadogContracts10.V2.Scorecard.Scores.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[rule][id]")
        public var filterRuleId: String?
        @Named("filter[rule][name]")
        public var filterRuleName: String?
        @Named("filter[rule][level]")
        public var filterRuleLevel: String?
        @Named("filter[rule][scorecard_id]")
        public var filterRuleScorecardId: String?
        @Named("filter[rule][is_custom]")
        public var filterRuleIsCustom: Bool?
        @Named("filter[rule][is_enabled]")
        public var filterRuleIsEnabled: Bool?
        public var sort: String?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(
            filterRuleId: String? = nil,
            filterRuleName: String? = nil,
            filterRuleLevel: String? = nil,
            filterRuleScorecardId: String? = nil,
            filterRuleIsCustom: Bool? = nil,
            filterRuleIsEnabled: Bool? = nil,
            sort: String? = nil,
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil
        ) {
            self.filterRuleId = filterRuleId
            self.filterRuleName = filterRuleName
            self.filterRuleLevel = filterRuleLevel
            self.filterRuleScorecardId = filterRuleScorecardId
            self.filterRuleIsCustom = filterRuleIsCustom
            self.filterRuleIsEnabled = filterRuleIsEnabled
            self.sort = sort
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
        }
    }
}
