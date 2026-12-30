public import Coder
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_24
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts20.V2.Statuspages.AccessPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            func list(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.StatusPageEmailAccessPolicyArrayResponse
            func create(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Request.CreateQuery,
                _ request: DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.StatusPageEmailAccessPolicyResponse
            func delete(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts20.V2.Statuspages.AccessPolicies.Email: HTTP.Interface {}

extension DatadogContracts20.V2.Statuspages.AccessPolicies.Email.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "access_policies/email"
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Request.ListQuery.self)
    }
}

extension DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "access_policies/email"
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Request.Create.self)
    }
}

extension DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "access_policies/email"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts20.V2.Statuspages.AccessPolicies.Email {
    public enum Request {}
}

extension DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.AccessPolicies.Email.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateStatusPageEmailAccessPolicyRequestData

        public init(data: Datadog.CreateStatusPageEmailAccessPolicyRequestData) {
            self.data = data
        }
    }
}
