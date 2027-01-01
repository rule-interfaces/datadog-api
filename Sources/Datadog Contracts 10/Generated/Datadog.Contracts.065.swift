import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revisions: Revisions.Interface, Sendable {
        public protocol Interface {
            func list(
                ruleId: String,
                _ query: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Revisions.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleRevisionsResponse
        }
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Revisions: HTTP.Interface {}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Revisions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/code_security/iac_custom_rules"
        \.ruleId
        "revisions"
        HTTP.Query.form(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Revisions.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Revisions {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Revisions.Request {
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
