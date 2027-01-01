public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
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

extension DatadogContracts4.V2.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var configure: DatadogContracts4.V2.Fleet.Deployments.Configure { get }
            var upgrade: DatadogContracts4.V2.Fleet.Deployments.Upgrade { get }
            func list(_ query: DatadogContracts4.V2.Fleet.Deployments.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.FleetDeploymentsV2Response
            func get(deploymentId: String) async throws(Datadog.Failure) -> Datadog.FleetDeploymentV2DetailResponse
            func cancel(deploymentId: String) async throws(Datadog.Failure) -> Datadog.FleetDeploymentV2CancelResponse
        }
    }
}

extension DatadogContracts4.V2.Fleet.Deployments: HTTP.Interface {}

extension DatadogContracts4.V2.Fleet.Deployments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/deployments"
        HTTP.Query.form(DatadogContracts4.V2.Fleet.Deployments.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.Fleet.Deployments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/deployments"
        \.deploymentId
    }
}

extension DatadogContracts4.V2.Fleet.Deployments.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/fleet/deployments"
        \.deploymentId
        "cancel"
    }
}

extension DatadogContracts4.V2.Fleet.Deployments {
    public enum Request {}
}

extension DatadogContracts4.V2.Fleet.Deployments.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var pageSize: Int64?
        public var pageNumber: Int64?
        public var sort: String?
        public var ascending: Bool?
        public var filter: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, ascending: Bool? = nil, filter: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.ascending = ascending
            self.filter = filter
        }
    }
}
