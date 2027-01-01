import Coder_Macros
public import Datadog_Types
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

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            var instances: DatadogContracts13.V2.Workflows.Instances { get }
            func list(_ query: DatadogContracts13.V2.Workflows.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListWorkflowsResponse
            func create(_ request: DatadogContracts13.V2.Workflows.Request.Create) async throws(Datadog.Failure) -> Datadog.CreateWorkflowResponse
            func get(workflowId: String) async throws(Datadog.Failure) -> Datadog.GetWorkflowResponse
            func update(workflowId: String, _ request: DatadogContracts13.V2.Workflows.Request.Update) async throws(Datadog.Failure) -> Datadog.UpdateWorkflowResponse
            func delete(workflowId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Workflows: HTTP.Interface {}

extension DatadogContracts13.V2.Workflows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/workflows"
        HTTP.Query.form(DatadogContracts13.V2.Workflows.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.Workflows.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/workflows"
        HTTP.Body.json(DatadogContracts13.V2.Workflows.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Workflows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/workflows"
        \.workflowId
    }
}

extension DatadogContracts13.V2.Workflows.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/workflows"
        \.workflowId
        HTTP.Body.json(DatadogContracts13.V2.Workflows.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Workflows.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/workflows"
        \.workflowId
    }
}

extension DatadogContracts13.V2.Workflows {
    public enum Request {}
}

extension DatadogContracts13.V2.Workflows.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var limit: Int64?
        public var page: Int64?
        public var sort: String?
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[search]")
        public var filterSearch: String?
        @Named("filter[triggerIds]")
        public var filterTriggerIds: [String]?
        @Named("filter[includeUnpublished]")
        public var filterIncludeUnpublished: Bool?
        @Named("filter[includeSpecs]")
        public var filterIncludeSpecs: Bool?

        public init(
            limit: Int64? = nil,
            page: Int64? = nil,
            sort: String? = nil,
            filterQuery: String? = nil,
            filterSearch: String? = nil,
            filterTriggerIds: [String]? = nil,
            filterIncludeUnpublished: Bool? = nil,
            filterIncludeSpecs: Bool? = nil
        ) {
            self.limit = limit
            self.page = page
            self.sort = sort
            self.filterQuery = filterQuery
            self.filterSearch = filterSearch
            self.filterTriggerIds = filterTriggerIds
            self.filterIncludeUnpublished = filterIncludeUnpublished
            self.filterIncludeSpecs = filterIncludeSpecs
        }
    }
}

extension DatadogContracts13.V2.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WorkflowData

        public init(data: Datadog.WorkflowData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WorkflowDataUpdate

        public init(data: Datadog.WorkflowDataUpdate) {
            self.data = data
        }
    }
}
