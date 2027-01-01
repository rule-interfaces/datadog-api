public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProjectedCost: ProjectedCost.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts13.V2.Usage.ProjectedCost.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ProjectedCostResponse
        }
    }
}

extension DatadogContracts13.V2.Usage.ProjectedCost: HTTP.Interface {}

extension DatadogContracts13.V2.Usage.ProjectedCost.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/projected_cost"
        HTTP.Query.form(DatadogContracts13.V2.Usage.ProjectedCost.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.Usage.ProjectedCost {
    public enum Request {}
}

extension DatadogContracts13.V2.Usage.ProjectedCost.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var view: String?
        public var includeConnectedAccounts: Bool?

        public init(view: String? = nil, includeConnectedAccounts: Bool? = nil) {
            self.view = view
            self.includeConnectedAccounts = includeConnectedAccounts
        }
    }
}
