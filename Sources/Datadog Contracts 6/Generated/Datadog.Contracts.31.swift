import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts6.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudAccounts: CloudAccounts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts6.V2.Cost.CloudAccounts.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CloudCostAccountsResponse
        }
    }
}

extension DatadogContracts6.V2.Cost.CloudAccounts: HTTP.Interface {}

extension DatadogContracts6.V2.Cost.CloudAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/cloud_accounts"
        HTTP.Query.form(DatadogContracts6.V2.Cost.CloudAccounts.Request.ListQuery.self)
    }
}

extension DatadogContracts6.V2.Cost.CloudAccounts {
    public enum Request {}
}

extension DatadogContracts6.V2.Cost.CloudAccounts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[cloud]")
        public var filterCloud: String?

        public init(filterCloud: String? = nil) {
            self.filterCloud = filterCloud
        }
    }
}
