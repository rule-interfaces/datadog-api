public import Coder
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_22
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

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.Policies.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.AiGatewayPolicyListResponse
            func create(
                _ query: DatadogContracts16.V2.Policies.Request.CreateQuery,
                _ request: DatadogContracts16.V2.Policies.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayPolicyResponse
            func get(inbound: String, _ query: DatadogContracts16.V2.Policies.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.AiGatewayPolicyResponse
            func delete(inbound: String, _ query: DatadogContracts16.V2.Policies.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.Policies: HTTP.Interface {}

extension DatadogContracts16.V2.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/policies"
        HTTP.Query.form(DatadogContracts16.V2.Policies.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/policies"
        HTTP.Query.form(DatadogContracts16.V2.Policies.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts16.V2.Policies.Request.Create.self)
    }
}

extension DatadogContracts16.V2.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/policies"
        \.inbound
        HTTP.Query.form(DatadogContracts16.V2.Policies.Request.GetQuery.self)
    }
}

extension DatadogContracts16.V2.Policies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/policies"
        \.inbound
        HTTP.Query.form(DatadogContracts16.V2.Policies.Request.DeleteQuery.self)
    }
}

extension DatadogContracts16.V2.Policies {
    public enum Request {}
}

extension DatadogContracts16.V2.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.userId = userId
        }
    }
}

extension DatadogContracts16.V2.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.userId = userId
        }
    }
}

extension DatadogContracts16.V2.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayPolicyRequestData

        public init(data: Datadog.AiGatewayPolicyRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.userId = userId
        }
    }
}

extension DatadogContracts16.V2.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.userId = userId
        }
    }
}
