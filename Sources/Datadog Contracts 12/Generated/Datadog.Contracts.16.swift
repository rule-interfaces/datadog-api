public import Datadog_Types
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension DatadogContracts12.V2.Integration.Gcp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StsDelegate: StsDelegate.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.GCPSTSDelegateAccountResponse
            func create(_ request: JSON) async throws(Datadog.Failure) -> Datadog.GCPSTSDelegateAccountResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Gcp.StsDelegate: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Gcp.StsDelegate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/gcp/sts_delegate"
    }
}

extension DatadogContracts12.V2.Integration.Gcp.StsDelegate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/gcp/sts_delegate"
        HTTP.Body.json(JSON.self)
    }
}
