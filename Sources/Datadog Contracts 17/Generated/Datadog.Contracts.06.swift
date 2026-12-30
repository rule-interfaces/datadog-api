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

extension DatadogContracts17.V2.RateLimits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            var summary: DatadogContracts17.V2.RateLimits.Instances.Summary { get }
            func list(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts17.V2.RateLimits.Instances.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitInstanceListResponse
        }
    }
}

extension DatadogContracts17.V2.RateLimits.Instances: HTTP.Interface {}

extension DatadogContracts17.V2.RateLimits.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rate-limits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "instances"
        HTTP.Query.form(DatadogContracts17.V2.RateLimits.Instances.Request.ListQuery.self)
    }
}

extension DatadogContracts17.V2.RateLimits.Instances {
    public enum Request {}
}

extension DatadogContracts17.V2.RateLimits.Instances.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var splitDim: [String]?
        public var sort: DatadogContracts17.V2.RateLimits.Instances.Request.ListQuery.Sort?
        public var limit: Int64?
        public var offset: Int64?

        public init(splitDim: [String]? = nil, sort: DatadogContracts17.V2.RateLimits.Instances.Request.ListQuery.Sort? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.splitDim = splitDim
            self.sort = sort
            self.limit = limit
            self.offset = offset
        }
    }
}

extension DatadogContracts17.V2.RateLimits.Instances.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension DatadogContracts17.V2.RateLimits.Instances.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case utilizationDesc = "utilization_desc"
        case lastSeenDesc = "last_seen_desc"
        case keyAsc = "key_asc"
    }
}
