public import Byte
public import Datadog_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Datadog.Failure) -> [Byte]
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Download: HTTP.Interface {}

extension DatadogContracts17.V2.RemoteConfig.Products.Cws.Policy.Download.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/cws/policy/download"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/zip"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "zip"), or: Datadog.Failure.refusal)
    }
}
