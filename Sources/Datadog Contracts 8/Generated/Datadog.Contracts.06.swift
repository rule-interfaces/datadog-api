public import Coder
import Coder_Macros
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

extension DatadogContracts8.V2.Experiments.Bandits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(
                banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts8.V2.Experiments.Bandits.Policies.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditPolicyHistoryV2DTOArray
        }
    }
}

extension DatadogContracts8.V2.Experiments.Bandits.Policies: HTTP.Interface {}

extension DatadogContracts8.V2.Experiments.Bandits.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/bandits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "policies"
        HTTP.Query.form(DatadogContracts8.V2.Experiments.Bandits.Policies.Request.ListQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.Bandits.Policies {
    public enum Request {}
}

extension DatadogContracts8.V2.Experiments.Bandits.Policies.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[from]")
        public var filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[to]")
        public var filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        public var sort: String?

        public init(
            filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil,
            sort: String? = nil
        ) {
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.sort = sort
        }
    }
}
