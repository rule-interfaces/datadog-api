import Coder_Macros
public import Datadog_Types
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

extension DatadogContracts1.V2.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExecutionPolicies: ExecutionPolicies.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts1.V2.Actions.ExecutionPolicies.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ExecutionPolicyListResponse
            func create(_ request: DatadogContracts1.V2.Actions.ExecutionPolicies.Request.Create) async throws(Datadog.Failure) -> Datadog.ExecutionPolicyResponse
            func get(policyId: String) async throws(Datadog.Failure) -> Datadog.ExecutionPolicyResponse
            func replace(policyId: String, _ request: DatadogContracts1.V2.Actions.ExecutionPolicies.Request.Replace) async throws(Datadog.Failure) -> Datadog.ExecutionPolicyResponse
            func delete(policyId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies: HTTP.Interface {}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/execution-policies"
        HTTP.Query.form(DatadogContracts1.V2.Actions.ExecutionPolicies.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions/execution-policies"
        HTTP.Body.json(DatadogContracts1.V2.Actions.ExecutionPolicies.Request.Create.self)
    }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/execution-policies"
        \.policyId
    }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/actions/execution-policies"
        \.policyId
        HTTP.Body.json(DatadogContracts1.V2.Actions.ExecutionPolicies.Request.Replace.self)
    }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/actions/execution-policies"
        \.policyId
    }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies {
    public enum Request {}
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int32?
        @Named("page[number]")
        public var pageNumber: Int32?
        @Named("filter[name]")
        public var filterName: String?
        @Named("filter[ids]")
        public var filterIds: [String]?
        @Named("filter[integration]")
        public var filterIntegration: [DatadogContracts1.V2.Actions.ExecutionPolicies.Request.ListQuery.FilterIntegration]?
        @Named("filter[effects]")
        public var filterEffects: [DatadogContracts1.V2.Actions.ExecutionPolicies.Request.ListQuery.FilterEffects]?
        @Named("filter[creator_ids]")
        public var filterCreatorIds: [String]?
        public var sort: [String]?

        public init(
            pageSize: Int32? = nil,
            pageNumber: Int32? = nil,
            filterName: String? = nil,
            filterIds: [String]? = nil,
            filterIntegration: [DatadogContracts1.V2.Actions.ExecutionPolicies.Request.ListQuery.FilterIntegration]? = nil,
            filterEffects: [DatadogContracts1.V2.Actions.ExecutionPolicies.Request.ListQuery.FilterEffects]? = nil,
            filterCreatorIds: [String]? = nil,
            sort: [String]? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.filterName = filterName
            self.filterIds = filterIds
            self.filterIntegration = filterIntegration
            self.filterEffects = filterEffects
            self.filterCreatorIds = filterCreatorIds
            self.sort = sort
        }
    }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExecutionPolicyCreateRequestData

        public init(data: Datadog.ExecutionPolicyCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExecutionPolicyUpdateRequestData

        public init(data: Datadog.ExecutionPolicyUpdateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Request.ListQuery.FilterIntegration {
    public var description: String { rawValue }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Request.ListQuery.FilterEffects {
    public var description: String { rawValue }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Request.ListQuery {
    public enum FilterIntegration: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case integrationKubernetes = "INTEGRATION_KUBERNETES"
        case integrationScript = "INTEGRATION_SCRIPT"
        case integrationRemoteAction = "INTEGRATION_REMOTE_ACTION"
        case integrationSlack = "INTEGRATION_SLACK"
        case integrationAws = "INTEGRATION_AWS"
        case integrationAzure = "INTEGRATION_AZURE"
    }
}

extension DatadogContracts1.V2.Actions.ExecutionPolicies.Request.ListQuery {
    public enum FilterEffects: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case allow
        case deny
    }
}
