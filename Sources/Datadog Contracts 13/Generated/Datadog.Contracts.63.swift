import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_20
public import Datadog_Types_9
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

extension DatadogContracts13.V2.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            var cancel: DatadogContracts13.V2.Workflows.Instances.Cancel { get }
            func list(workflowId: String, _ query: DatadogContracts13.V2.Workflows.Instances.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.WorkflowListInstancesResponse
            func create(workflowId: String, _ request: DatadogContracts13.V2.Workflows.Instances.Request.Create) async throws(Datadog.Failure) -> Datadog.WorkflowInstanceCreateResponse
            func get(workflowId: String, instanceId: String) async throws(Datadog.Failure) -> Datadog.WorklflowGetInstanceResponse
        }
    }
}

extension DatadogContracts13.V2.Workflows.Instances: HTTP.Interface {}

extension DatadogContracts13.V2.Workflows.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/workflows"
        \.workflowId
        "instances"
        HTTP.Query.form(DatadogContracts13.V2.Workflows.Instances.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.Workflows.Instances.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/workflows"
        \.workflowId
        "instances"
        HTTP.Body.json(DatadogContracts13.V2.Workflows.Instances.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Workflows.Instances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/workflows"
        \.workflowId
        "instances"
        \.instanceId
    }
}

extension DatadogContracts13.V2.Workflows.Instances {
    public enum Request {}
}

extension DatadogContracts13.V2.Workflows.Instances.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension DatadogContracts13.V2.Workflows.Instances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var meta: Datadog.WorkflowInstanceCreateMeta?

        public init(meta: Datadog.WorkflowInstanceCreateMeta? = nil) {
            self.meta = meta
        }
    }
}
