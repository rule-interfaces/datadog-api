public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomRules: CustomRules.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafCustomRuleListResponse
            func create(_ request: DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Request.Create) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafCustomRuleResponse
            func get(customRuleId: String) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafCustomRuleResponse
            func replace(
                customRuleId: String,
                _ request: DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityWafCustomRuleResponse
            func delete(customRuleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules: HTTP.Interface {}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/asm/waf/custom_rules"
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/remote_config/products/asm/waf/custom_rules"
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Request.Create.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/asm/waf/custom_rules"
        \.customRuleId
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/remote_config/products/asm/waf/custom_rules"
        \.customRuleId
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Request.Replace.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/remote_config/products/asm/waf/custom_rules"
        \.customRuleId
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules {
    public enum Request {}
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityWafCustomRuleCreateData

        public init(data: Datadog.ApplicationSecurityWafCustomRuleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Asm.Waf.CustomRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityWafCustomRuleUpdateData

        public init(data: Datadog.ApplicationSecurityWafCustomRuleUpdateData) {
            self.data = data
        }
    }
}
