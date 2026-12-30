public import Coder
public import Datadog_Types
public import Datadog_Types_20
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

extension DatadogContracts21.V2.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CostByOrg: CostByOrg.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts21.V2.Usage.CostByOrg.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CostByOrgResponse
        }
    }
}

extension DatadogContracts21.V2.Usage.CostByOrg: HTTP.Interface {}

extension DatadogContracts21.V2.Usage.CostByOrg.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/cost_by_org"
        HTTP.Query.form(DatadogContracts21.V2.Usage.CostByOrg.Request.ListQuery.self)
    }
}

extension DatadogContracts21.V2.Usage.CostByOrg {
    public enum Request {}
}

extension DatadogContracts21.V2.Usage.CostByOrg.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.startMonth = startMonth
            self.endMonth = endMonth
        }
    }
}
