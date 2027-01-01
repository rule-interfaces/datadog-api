public import Coder
public import Datadog_Types
public import Datadog_Types_20
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562

extension DatadogContracts1.V2.Budgets.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dimensions: Dimensions.Interface, Sendable {
        public protocol Interface {
            func list(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts1.V2.Budgets.Instances.Dimensions.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetInstanceDimensionListResponse
        }
    }
}

extension DatadogContracts1.V2.Budgets.Instances.Dimensions: HTTP.Interface {}

extension DatadogContracts1.V2.Budgets.Instances.Dimensions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/budgets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "instances/dimensions"
        HTTP.Query.form(DatadogContracts1.V2.Budgets.Instances.Dimensions.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.Budgets.Instances.Dimensions {
    public enum Request {}
}

extension DatadogContracts1.V2.Budgets.Instances.Dimensions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var window: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var splitDim: [String]?
        public var dim: [String]?
        public var query: String?
        public var value: [String]?
        public var limit: Int64?

        public init(window: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, splitDim: [String]? = nil, dim: [String]? = nil, query: String? = nil, value: [String]? = nil, limit: Int64? = nil) {
            self.window = window
            self.splitDim = splitDim
            self.dim = dim
            self.query = query
            self.value = value
            self.limit = limit
        }
    }
}
