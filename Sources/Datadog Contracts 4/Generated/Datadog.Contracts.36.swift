import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts4.V2.Governance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts4.V2.Governance.Insights.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.GovernanceInsightsResponse
        }
    }
}

extension DatadogContracts4.V2.Governance.Insights: HTTP.Interface {}

extension DatadogContracts4.V2.Governance.Insights.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/insights"
        HTTP.Query.form(DatadogContracts4.V2.Governance.Insights.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.Governance.Insights {
    public enum Request {}
}

extension DatadogContracts4.V2.Governance.Insights.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[product]")
        public var filterProduct: [String]?

        public init(filterProduct: [String]? = nil) {
            self.filterProduct = filterProduct
        }
    }
}
