public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_20
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2.RemoteConfig.Products.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            var download: DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Download { get }
            func list() async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentPoliciesListResponse
            func create(_ request: DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Request.Create) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentPolicyResponse
            func get(policyId: String) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentPolicyResponse
            func update(
                policyId: String,
                _ request: DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.CloudWorkloadSecurityAgentPolicyResponse
            func delete(policyId: String) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy: HTTP.Interface {}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/cws/policy"
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/remote_config/products/cws/policy"
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Request.Create.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/remote_config/products/cws/policy/download")
        "api/v2/remote_config/products/cws/policy"
        \.policyId
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/remote_config/products/cws/policy"
        \.policyId
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Request.Update.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/remote_config/products/cws/policy"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy {
    public enum Request {}
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudWorkloadSecurityAgentPolicyCreateData

        public init(data: Datadog.CloudWorkloadSecurityAgentPolicyCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudWorkloadSecurityAgentPolicyUpdateData

        public init(data: Datadog.CloudWorkloadSecurityAgentPolicyUpdateData) {
            self.data = data
        }
    }
}
