public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts21.V2.Usage.Quotas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pending: Pending.Interface, Sendable {
        public protocol Interface {
            func delete(quotaNamespace: String, id: String, _ query: DatadogContracts21.V2.Usage.Quotas.Pending.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts21.V2.Usage.Quotas.Pending: HTTP.Interface {}

extension DatadogContracts21.V2.Usage.Quotas.Pending.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/usage/quotas"
        \.quotaNamespace
        \.id
        "pending"
        HTTP.Query.form(DatadogContracts21.V2.Usage.Quotas.Pending.Request.DeleteQuery.self)
    }
}

extension DatadogContracts21.V2.Usage.Quotas.Pending {
    public enum Request {}
}

extension DatadogContracts21.V2.Usage.Quotas.Pending.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeDescendants: Bool?

        public init(includeDescendants: Bool? = nil) {
            self.includeDescendants = includeDescendants
        }
    }
}
