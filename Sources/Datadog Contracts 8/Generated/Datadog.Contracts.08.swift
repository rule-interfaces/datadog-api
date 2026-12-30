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
    public struct TrafficSummary: TrafficSummary.Interface, Sendable {
        public protocol Interface {
            func get(
                banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts8.V2.Experiments.Bandits.TrafficSummary.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditTrafficSummaryV2DTO
        }
    }
}

extension DatadogContracts8.V2.Experiments.Bandits.TrafficSummary: HTTP.Interface {}

extension DatadogContracts8.V2.Experiments.Bandits.TrafficSummary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/bandits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "traffic-summary"
        HTTP.Query.form(DatadogContracts8.V2.Experiments.Bandits.TrafficSummary.Request.GetQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.Bandits.TrafficSummary {
    public enum Request {}
}

extension DatadogContracts8.V2.Experiments.Bandits.TrafficSummary.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[from]")
        public var filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[to]")
        public var filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.filterFrom = filterFrom
            self.filterTo = filterTo
        }
    }
}
