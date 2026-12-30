public import Coder
public import Datadog_Types
public import Datadog_Types_16
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts17.V2.RateLimits.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitInstancesSummaryListResponse
            func get(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts17.V2.RateLimits.Instances.Summary.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitInstancesSummaryResponse
        }
    }
}

extension DatadogContracts17.V2.RateLimits.Instances.Summary: HTTP.Interface {}

extension DatadogContracts17.V2.RateLimits.Instances.Summary.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rate-limits/instances/summary"
    }
}

extension DatadogContracts17.V2.RateLimits.Instances.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rate-limits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "instances/summary"
        HTTP.Query.form(DatadogContracts17.V2.RateLimits.Instances.Summary.Request.GetQuery.self)
    }
}

extension DatadogContracts17.V2.RateLimits.Instances.Summary {
    public enum Request {}
}

extension DatadogContracts17.V2.RateLimits.Instances.Summary.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var splitDim: [String]?

        public init(splitDim: [String]? = nil) {
            self.splitDim = splitDim
        }
    }
}
