public import Coder
public import Datadog_Types
public import Datadog_Types_15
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

extension DatadogContracts1.V2.Budgets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            var capacity: DatadogContracts1.V2.Budgets.Instances.Capacity { get }
            var dimensions: DatadogContracts1.V2.Budgets.Instances.Dimensions { get }
            var reset: DatadogContracts1.V2.Budgets.Instances.Reset { get }
            var summary: DatadogContracts1.V2.Budgets.Instances.Summary { get }
            func list(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts1.V2.Budgets.Instances.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetInstanceListResponse
        }
    }
}

extension DatadogContracts1.V2.Budgets.Instances: HTTP.Interface {}

extension DatadogContracts1.V2.Budgets.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/budgets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "instances"
        HTTP.Query.form(DatadogContracts1.V2.Budgets.Instances.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.Budgets.Instances {
    public enum Request {}
}

extension DatadogContracts1.V2.Budgets.Instances.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var window: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var splitDim: [String]?
        public var sort: DatadogContracts1.V2.Budgets.Instances.Request.ListQuery.Sort?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            window: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            splitDim: [String]? = nil,
            sort: DatadogContracts1.V2.Budgets.Instances.Request.ListQuery.Sort? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.window = window
            self.splitDim = splitDim
            self.sort = sort
            self.limit = limit
            self.offset = offset
        }
    }
}

extension DatadogContracts1.V2.Budgets.Instances.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension DatadogContracts1.V2.Budgets.Instances.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case spendDesc = "spend_desc"
        case spendAsc = "spend_asc"
        case keyAsc = "key_asc"
    }
}
