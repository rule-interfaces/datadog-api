public import Datadog_Types
public import Datadog_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Host: Host.Interface, Sendable {
        public protocol Interface {
            func mute(hostName: String, _ request: DatadogContracts14.V1.Host.Request.Mute) async throws(Datadog.Failure) -> Datadog.HostMuteResponse
            func unmute(hostName: String) async throws(Datadog.Failure) -> Datadog.HostMuteResponse
        }
    }
}

extension DatadogContracts14.V1.Host: HTTP.Interface {}

extension DatadogContracts14.V1.Host.Mute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/host"
        \.hostName
        "mute"
        HTTP.Body.json(DatadogContracts14.V1.Host.Request.Mute.self)
    }
}

extension DatadogContracts14.V1.Host.Unmute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/host"
        \.hostName
        "unmute"
    }
}

extension DatadogContracts14.V1.Host {
    public enum Request {}
}

extension DatadogContracts14.V1.Host.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mute: Hashable, Sendable, JSON.Coded {
        public var end: Int64?
        public var message: String?
        public var override: Bool?

        public init(end: Int64? = nil, message: String? = nil, override: Bool? = nil) {
            self.end = end
            self.message = message
            self.override = override
        }
    }
}
