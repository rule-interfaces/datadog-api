import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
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

extension DatadogContracts10.V2.Security.CodeSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IacCustomRules: IacCustomRules.Interface, Sendable {
        public protocol Interface {
            var validate: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Validate { get }
            var publish: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Publish { get }
            var revisions: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Revisions { get }
            func list(_ query: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRulesResponse
            func create(_ request: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request.Create) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleResponse
            func get(ruleId: String) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleResponse
            func update(ruleId: String, _ request: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request.Update) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleResponse
            func delete(ruleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules: HTTP.Interface {}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/code_security/iac_custom_rules"
        HTTP.Query.form(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/code_security/iac_custom_rules"
        HTTP.Body.json(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/code_security/iac_custom_rules"
        \.ruleId
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security/code_security/iac_custom_rules"
        \.ruleId
        HTTP.Body.json(DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security/code_security/iac_custom_rules"
        \.ruleId
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[platform]")
        public var filterPlatform: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request.ListQuery.FilterPlatform?
        @Named("filter[provider]")
        public var filterProvider: String?
        @Named("filter[is_published]")
        public var filterIsPublished: Bool?
        @Named("filter[query]")
        public var filterQuery: String?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            filterPlatform: DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request.ListQuery.FilterPlatform? = nil,
            filterProvider: String? = nil,
            filterIsPublished: Bool? = nil,
            filterQuery: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.filterPlatform = filterPlatform
            self.filterProvider = filterProvider
            self.filterIsPublished = filterIsPublished
            self.filterQuery = filterQuery
        }
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityIaCCustomRuleCreateData

        public init(data: Datadog.SecurityIaCCustomRuleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityIaCCustomRuleUpdateData

        public init(data: Datadog.SecurityIaCCustomRuleUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request.ListQuery.FilterPlatform {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.CodeSecurity.IacCustomRules.Request.ListQuery {
    public enum FilterPlatform: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case ansible
        case cicd
        case cloudformation
        case dockerCompose = "docker_compose"
        case dockerfile
        case kubernetes
        case terraform
    }
}
