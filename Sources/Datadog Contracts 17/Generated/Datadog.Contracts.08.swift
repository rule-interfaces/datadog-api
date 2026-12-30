public import Coder
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts17.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RateLimits: RateLimits.Interface, Sendable {
        public protocol Interface {
            var instances: DatadogContracts17.V2.RateLimits.Instances { get }
            var usage: DatadogContracts17.V2.RateLimits.Usage { get }
            func list() async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitListResponse
            func create(_ request: DatadogContracts17.V2.RateLimits.Request.Create) async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitResponse
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitResponse
            func update(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts17.V2.RateLimits.Request.Update) async throws(Datadog.Failure) -> Datadog.AiGatewayRateLimitResponse
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.RateLimits: HTTP.Interface {}

extension DatadogContracts17.V2.RateLimits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rate-limits"
    }
}

extension DatadogContracts17.V2.RateLimits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rate-limits"
        HTTP.Body.json(DatadogContracts17.V2.RateLimits.Request.Create.self)
    }
}

extension DatadogContracts17.V2.RateLimits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/rate-limits/usage")
        "api/v2/rate-limits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts17.V2.RateLimits.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rate-limits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts17.V2.RateLimits.Request.Update.self)
    }
}

extension DatadogContracts17.V2.RateLimits.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rate-limits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts17.V2.RateLimits {
    public enum Request {}
}

extension DatadogContracts17.V2.RateLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayRateLimitCreateData

        public init(data: Datadog.AiGatewayRateLimitCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.RateLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayRateLimitUpdateData

        public init(data: Datadog.AiGatewayRateLimitUpdateData) {
            self.data = data
        }
    }
}
