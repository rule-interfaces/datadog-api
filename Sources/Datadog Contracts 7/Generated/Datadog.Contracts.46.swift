public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.Dora {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts7.V2.Dora.Deployments.Request.Create) async throws(Datadog.Failure) -> Datadog.DORADeploymentsListResponse
            func update(_ request: DatadogContracts7.V2.Dora.Deployments.Request.UpdateRequest) async throws(Datadog.Failure)
            func get(deploymentId: String) async throws(Datadog.Failure) -> Datadog.DORADeploymentFetchResponse
            func update(deploymentId: String, _ request: DatadogContracts7.V2.Dora.Deployments.Request.UpdateDeploymentId) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts7.V2.Dora.Deployments: HTTP.Interface {}

extension DatadogContracts7.V2.Dora.Deployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dora/deployments"
        HTTP.Body.json(DatadogContracts7.V2.Dora.Deployments.Request.Create.self)
    }
}

extension DatadogContracts7.V2.Dora.Deployments.UpdateRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/dora/deployments"
        HTTP.Body.json(DatadogContracts7.V2.Dora.Deployments.Request.UpdateRequest.self)
    }
}

extension DatadogContracts7.V2.Dora.Deployments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/dora/deployments"
        \.deploymentId
    }
}

extension DatadogContracts7.V2.Dora.Deployments.UpdateDeploymentId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/dora/deployments"
        \.deploymentId
        HTTP.Body.json(DatadogContracts7.V2.Dora.Deployments.Request.UpdateDeploymentId.self)
    }
}

extension DatadogContracts7.V2.Dora.Deployments {
    public enum Request {}
}

extension DatadogContracts7.V2.Dora.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DORAListDeploymentsRequestData

        public init(data: Datadog.DORAListDeploymentsRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.Dora.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRequest: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DORADeploymentPatchByVersionRequestData

        public init(data: Datadog.DORADeploymentPatchByVersionRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.Dora.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDeploymentId: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DORADeploymentPatchRequestData

        public init(data: Datadog.DORADeploymentPatchRequestData) {
            self.data = data
        }
    }
}
