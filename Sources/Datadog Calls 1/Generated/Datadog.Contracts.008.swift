public import Datadog_Types
public import Datadog_Types_11
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpRanges: IpRanges.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.IPRanges
        }
    }
}

extension DatadogContracts.API.IpRanges: HTTP.Interface {}

extension DatadogContracts.API.IpRanges.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Target.Host("ip-ranges.{site}", from: "api.{site}")
    }
}
