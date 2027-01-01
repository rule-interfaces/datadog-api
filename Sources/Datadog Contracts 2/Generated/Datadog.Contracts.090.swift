public import Coder
public import Datadog_Types
public import Datadog_Types_18
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension DatadogContracts2.V2.CostByTag {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MonthlyCostAttribution: MonthlyCostAttribution.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts2.V2.CostByTag.MonthlyCostAttribution.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MonthlyCostAttributionResponse
        }
    }
}

extension DatadogContracts2.V2.CostByTag.MonthlyCostAttribution: HTTP.Interface {}

extension DatadogContracts2.V2.CostByTag.MonthlyCostAttribution.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost_by_tag/monthly_cost_attribution"
        HTTP.Query.form(DatadogContracts2.V2.CostByTag.MonthlyCostAttribution.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.CostByTag.MonthlyCostAttribution {
    public enum Request {}
}

extension DatadogContracts2.V2.CostByTag.MonthlyCostAttribution.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var fields: String
        public var endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sortDirection: DatadogContracts2.V2.CostByTag.MonthlyCostAttribution.Request.ListQuery.SortDirection?
        public var sortName: String?
        public var tagBreakdownKeys: String?
        public var nextRecordId: String?
        public var includeDescendants: Bool?

        public init(
            startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fields: String,
            endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sortDirection: DatadogContracts2.V2.CostByTag.MonthlyCostAttribution.Request.ListQuery.SortDirection? = nil,
            sortName: String? = nil,
            tagBreakdownKeys: String? = nil,
            nextRecordId: String? = nil,
            includeDescendants: Bool? = nil
        ) {
            self.startMonth = startMonth
            self.fields = fields
            self.endMonth = endMonth
            self.sortDirection = sortDirection
            self.sortName = sortName
            self.tagBreakdownKeys = tagBreakdownKeys
            self.nextRecordId = nextRecordId
            self.includeDescendants = includeDescendants
        }
    }
}

extension DatadogContracts2.V2.CostByTag.MonthlyCostAttribution.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.CostByTag.MonthlyCostAttribution.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}
