import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_23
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
    public struct Outcomes: Outcomes.Interface, Sendable {
        public protocol Interface {
            var batch: DatadogContracts10.V2.Scorecard.Outcomes.Batch { get }
            func list(_ query: DatadogContracts10.V2.Scorecard.Outcomes.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.OutcomesResponse
            func create(_ request: DatadogContracts10.V2.Scorecard.Outcomes.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Scorecard.Outcomes: HTTP.Interface {}

extension DatadogContracts10.V2.Scorecard.Outcomes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/scorecard/outcomes"
        HTTP.Query.form(DatadogContracts10.V2.Scorecard.Outcomes.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Scorecard.Outcomes.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/scorecard/outcomes"
        HTTP.Body.json(DatadogContracts10.V2.Scorecard.Outcomes.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Scorecard.Outcomes {
    public enum Request {}
}

extension DatadogContracts10.V2.Scorecard.Outcomes.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var include: String?
        @Named("fields[outcome]")
        public var fieldsOutcome: String?
        @Named("fields[rule]")
        public var fieldsRule: String?
        @Named("filter[outcome][service_name]")
        public var filterOutcomeServiceName: String?
        @Named("filter[outcome][state]")
        public var filterOutcomeState: String?
        @Named("filter[rule][enabled]")
        public var filterRuleEnabled: Bool?
        @Named("filter[rule][id]")
        public var filterRuleId: String?
        @Named("filter[rule][name]")
        public var filterRuleName: String?

        public init(
            pageSize: Int64? = nil,
            pageOffset: Int64? = nil,
            include: String? = nil,
            fieldsOutcome: String? = nil,
            fieldsRule: String? = nil,
            filterOutcomeServiceName: String? = nil,
            filterOutcomeState: String? = nil,
            filterRuleEnabled: Bool? = nil,
            filterRuleId: String? = nil,
            filterRuleName: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageOffset = pageOffset
            self.include = include
            self.fieldsOutcome = fieldsOutcome
            self.fieldsRule = fieldsRule
            self.filterOutcomeServiceName = filterOutcomeServiceName
            self.filterOutcomeState = filterOutcomeState
            self.filterRuleEnabled = filterRuleEnabled
            self.filterRuleId = filterRuleId
            self.filterRuleName = filterRuleName
        }
    }
}

extension DatadogContracts10.V2.Scorecard.Outcomes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateOutcomesAsyncRequestData?

        public init(data: Datadog.UpdateOutcomesAsyncRequestData? = nil) {
            self.data = data
        }
    }
}
