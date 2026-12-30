import Coder_Macros
public import Datadog_Types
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

extension DatadogContracts15.V2.OnCall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EscalationPolicies: EscalationPolicies.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts15.V2.OnCall.EscalationPolicies.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.EscalationPolicies
            func create(
                _ query: DatadogContracts15.V2.OnCall.EscalationPolicies.Request.CreateQuery,
                _ request: DatadogContracts15.V2.OnCall.EscalationPolicies.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.EscalationPolicy
            func get(policyId: String, _ query: DatadogContracts15.V2.OnCall.EscalationPolicies.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.EscalationPolicy
            func replace(
                policyId: String,
                _ query: DatadogContracts15.V2.OnCall.EscalationPolicies.Request.ReplaceQuery,
                _ request: DatadogContracts15.V2.OnCall.EscalationPolicies.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.EscalationPolicy
            func delete(policyId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies: HTTP.Interface {}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/escalation-policies"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.EscalationPolicies.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/escalation-policies"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.EscalationPolicies.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts15.V2.OnCall.EscalationPolicies.Request.Create.self)
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/escalation-policies"
        \.policyId
        HTTP.Query.form(DatadogContracts15.V2.OnCall.EscalationPolicies.Request.GetQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/on-call/escalation-policies"
        \.policyId
        HTTP.Query.form(DatadogContracts15.V2.OnCall.EscalationPolicies.Request.ReplaceQuery.self)
        HTTP.Body.json(DatadogContracts15.V2.OnCall.EscalationPolicies.Request.Replace.self)
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/on-call/escalation-policies"
        \.policyId
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies {
    public enum Request {}
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[team_id]")
        public var filterTeamId: String?
        @Named("filter[user_id]")
        public var filterUserId: String?
        @Named("filter[schedule_id]")
        public var filterScheduleId: String?
        @Named("filter[tags]")
        public var filterTags: String?
        @Named("filter[tags_any]")
        public var filterTagsAny: String?
        public var include: String?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            filterQuery: String? = nil,
            filterTeamId: String? = nil,
            filterUserId: String? = nil,
            filterScheduleId: String? = nil,
            filterTags: String? = nil,
            filterTagsAny: String? = nil,
            include: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.filterQuery = filterQuery
            self.filterTeamId = filterTeamId
            self.filterUserId = filterUserId
            self.filterScheduleId = filterScheduleId
            self.filterTags = filterTags
            self.filterTagsAny = filterTagsAny
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EscalationPolicyCreateRequestData

        public init(data: Datadog.EscalationPolicyCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.EscalationPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EscalationPolicyUpdateRequestData

        public init(data: Datadog.EscalationPolicyUpdateRequestData) {
            self.data = data
        }
    }
}
