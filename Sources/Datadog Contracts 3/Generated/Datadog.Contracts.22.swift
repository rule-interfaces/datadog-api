import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_15
public import Datadog_Types_20
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeploymentGates: DeploymentGates.Interface, Sendable {
        public protocol Interface {
            var evaluations: DatadogContracts3.V2.DeploymentGates.Evaluations { get }
            var rules: DatadogContracts3.V2.DeploymentGates.Rules { get }
            func list(_ query: DatadogContracts3.V2.DeploymentGates.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.DeploymentGatesListResponse
            func create(_ request: DatadogContracts3.V2.DeploymentGates.Request.Create) async throws(Datadog.Failure) -> Datadog.DeploymentGateResponse
            func get(gateId: String) async throws(Datadog.Failure) -> Datadog.DeploymentGateResponse
            func replace(gateId: String, _ request: DatadogContracts3.V2.DeploymentGates.Request.Replace) async throws(Datadog.Failure) -> Datadog.DeploymentGateResponse
            func delete(gateId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.DeploymentGates: HTTP.Interface {}

extension DatadogContracts3.V2.DeploymentGates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/deployment_gates"
        HTTP.Query.form(DatadogContracts3.V2.DeploymentGates.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.DeploymentGates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/deployment_gates"
        HTTP.Body.json(DatadogContracts3.V2.DeploymentGates.Request.Create.self)
    }
}

extension DatadogContracts3.V2.DeploymentGates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/deployment_gates/evaluations")
        "api/v2/deployment_gates"
        \.gateId
    }
}

extension DatadogContracts3.V2.DeploymentGates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/deployment_gates"
        \.gateId
        HTTP.Body.json(DatadogContracts3.V2.DeploymentGates.Request.Replace.self)
    }
}

extension DatadogContracts3.V2.DeploymentGates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/deployment_gates"
        \.gateId
    }
}

extension DatadogContracts3.V2.DeploymentGates {
    public enum Request {}
}

extension DatadogContracts3.V2.DeploymentGates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[service]")
        public var filterService: String?
        @Named("filter[env]")
        public var filterEnv: String?
        @Named("filter[identifier]")
        public var filterIdentifier: String?
        @Named("filter[dry_run]")
        public var filterDryRun: Bool?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[size]")
        public var pageSize: Int64?

        public init(filterService: String? = nil, filterEnv: String? = nil, filterIdentifier: String? = nil, filterDryRun: Bool? = nil, pageCursor: String? = nil, pageSize: Int64? = nil) {
            self.filterService = filterService
            self.filterEnv = filterEnv
            self.filterIdentifier = filterIdentifier
            self.filterDryRun = filterDryRun
            self.pageCursor = pageCursor
            self.pageSize = pageSize
        }
    }
}

extension DatadogContracts3.V2.DeploymentGates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateDeploymentGateParamsData

        public init(data: Datadog.CreateDeploymentGateParamsData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.DeploymentGates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateDeploymentGateParamsData

        public init(data: Datadog.UpdateDeploymentGateParamsData) {
            self.data = data
        }
    }
}
