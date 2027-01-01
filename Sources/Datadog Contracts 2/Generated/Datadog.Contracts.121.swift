public import Datadog_Types
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.DataCapture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.AiGatewayCaptureConfigurationResponse
        }
    }
}

extension DatadogContracts2.V2.DataCapture.Configuration: HTTP.Interface {}

extension DatadogContracts2.V2.DataCapture.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/data-capture/configuration"
    }
}
