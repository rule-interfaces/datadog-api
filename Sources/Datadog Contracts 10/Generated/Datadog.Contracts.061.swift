public import Datadog_Types
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.Security.Asm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            func get(serviceFilter: String) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityServicesResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Asm.Services: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Asm.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/asm/services"
        \.serviceFilter
    }
}
