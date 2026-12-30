public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts18.V2.Rum.Operations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByName: ByName.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Datadog.Failure) -> Datadog.RUMOperationResponse
        }
    }
}

extension DatadogContracts18.V2.Rum.Operations.ByName: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Operations.ByName.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/operations/by-name"
        \.name
    }
}
