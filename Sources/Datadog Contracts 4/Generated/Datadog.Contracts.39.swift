import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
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

extension DatadogContracts4.V2.Governance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagRules: TagRules.Interface, Sendable {
        public protocol Interface {
            var score: DatadogContracts4.V2.Governance.TagRules.Score { get }
            func list(_ query: DatadogContracts4.V2.Governance.TagRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TagRulesListResponse
            func create(_ request: DatadogContracts4.V2.Governance.TagRules.Request.Create) async throws(Datadog.Failure) -> Datadog.TagRuleResponse
            func get(ruleId: String, _ query: DatadogContracts4.V2.Governance.TagRules.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.TagRuleResponse
            func update(ruleId: String, _ request: DatadogContracts4.V2.Governance.TagRules.Request.Update) async throws(Datadog.Failure) -> Datadog.TagRuleResponse
            func delete(ruleId: String, _ query: DatadogContracts4.V2.Governance.TagRules.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts4.V2.Governance.TagRules: HTTP.Interface {}

extension DatadogContracts4.V2.Governance.TagRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/tag_rules"
        HTTP.Query.form(DatadogContracts4.V2.Governance.TagRules.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.Governance.TagRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/governance/tag_rules"
        HTTP.Body.json(DatadogContracts4.V2.Governance.TagRules.Request.Create.self)
    }
}

extension DatadogContracts4.V2.Governance.TagRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/tag_rules"
        \.ruleId
        HTTP.Query.form(DatadogContracts4.V2.Governance.TagRules.Request.GetQuery.self)
    }
}

extension DatadogContracts4.V2.Governance.TagRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/governance/tag_rules"
        \.ruleId
        HTTP.Body.json(DatadogContracts4.V2.Governance.TagRules.Request.Update.self)
    }
}

extension DatadogContracts4.V2.Governance.TagRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/governance/tag_rules"
        \.ruleId
        HTTP.Query.form(DatadogContracts4.V2.Governance.TagRules.Request.DeleteQuery.self)
    }
}

extension DatadogContracts4.V2.Governance.TagRules {
    public enum Request {}
}

extension DatadogContracts4.V2.Governance.TagRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeDisabled: Bool?
        public var includeDeleted: Bool?
        public var include: String?
        @Named("filter[source]")
        public var filterSource: DatadogContracts4.V2.Governance.TagRules.Request.ListQuery.FilterSource?
        public var tsStart: Int64?
        public var tsEnd: Int64?

        public init(
            includeDisabled: Bool? = nil,
            includeDeleted: Bool? = nil,
            include: String? = nil,
            filterSource: DatadogContracts4.V2.Governance.TagRules.Request.ListQuery.FilterSource? = nil,
            tsStart: Int64? = nil,
            tsEnd: Int64? = nil
        ) {
            self.includeDisabled = includeDisabled
            self.includeDeleted = includeDeleted
            self.include = include
            self.filterSource = filterSource
            self.tsStart = tsStart
            self.tsEnd = tsEnd
        }
    }
}

extension DatadogContracts4.V2.Governance.TagRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TagRuleCreateData

        public init(data: Datadog.TagRuleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.Governance.TagRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?
        public var tsStart: Int64?
        public var tsEnd: Int64?

        public init(include: String? = nil, tsStart: Int64? = nil, tsEnd: Int64? = nil) {
            self.include = include
            self.tsStart = tsStart
            self.tsEnd = tsEnd
        }
    }
}

extension DatadogContracts4.V2.Governance.TagRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TagRuleUpdateData

        public init(data: Datadog.TagRuleUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.Governance.TagRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var hardDelete: Bool?

        public init(hardDelete: Bool? = nil) {
            self.hardDelete = hardDelete
        }
    }
}

extension DatadogContracts4.V2.Governance.TagRules.Request.ListQuery.FilterSource {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.Governance.TagRules.Request.ListQuery {
    public enum FilterSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case logs
        case spans
        case metrics
        case rum
        case feed
    }
}
