import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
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

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityPolicyListResponse
            func create(_ request: DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request.Create) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityPolicyResponse
            func get(policyId: String) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityPolicyResponse
            func replace(
                policyId: String,
                _ request: DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityPolicyResponse
            func delete(policyId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies: HTTP.Interface {}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/asm/waf/policies"
        HTTP.Query.form(DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request.ListQuery.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/remote_config/products/asm/waf/policies"
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request.Create.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/asm/waf/policies"
        \.policyId
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/remote_config/products/asm/waf/policies"
        \.policyId
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request.Replace.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/remote_config/products/asm/waf/policies"
        \.policyId
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies {
    public enum Request {}
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[env]")
        public var filterEnv: String?
        @Named("filter[service]")
        public var filterService: String?

        public init(filterEnv: String? = nil, filterService: String? = nil) {
            self.filterEnv = filterEnv
            self.filterService = filterService
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityPolicyCreateData

        public init(data: Datadog.ApplicationSecurityPolicyCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityPolicyUpdateData

        public init(data: Datadog.ApplicationSecurityPolicyUpdateData) {
            self.data = data
        }
    }
}
