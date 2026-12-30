public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts16.V2.ProductAnalytics.Mapping {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(entity: String) async throws(Datadog.Failure) -> Datadog.ListConnectionsResponse
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Mapping.Connections: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Mapping.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/product-analytics"
        \.entity
        "mapping/connections"
    }
}
