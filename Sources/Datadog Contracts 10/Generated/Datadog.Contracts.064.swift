public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publish: Publish.Interface, Sendable {
        public protocol Interface {
            func update(
                ruleId: String,
                _ request: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Publish.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleResponse
        }
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Publish: HTTP.Interface {}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Publish.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security/code_security/iac_custom_rules"
        \.ruleId
        "publish"
        HTTP.Body.json(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Publish.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Publish {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Publish.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityIaCCustomRulePublishData

        public init(data: Datadog.SecurityIaCCustomRulePublishData) {
            self.data = data
        }
    }
}
