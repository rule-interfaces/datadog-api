public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Validate.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleValidationResponse
        }
    }
}

extension DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Validate: HTTP.Interface {}

extension DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Validate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/code_security/iac_custom_rules/validate"
        HTTP.Body.json(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Validate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Validate {
    public enum RequestValues {}
}

extension DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Validate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityIaCCustomRuleValidationRequestData

        public init(data: Datadog.SecurityIaCCustomRuleValidationRequestData) {
            self.data = data
        }
    }
}
