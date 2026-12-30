public import Datadog_Types
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts16.V2.ProductAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mapping: Mapping.Interface, Sendable {
        public protocol Interface {
            var connection: DatadogContracts16.V2.ProductAnalytics.Mapping.Connection { get }
            var connections: DatadogContracts16.V2.ProductAnalytics.Mapping.Connections { get }
            func get(entity: String) async throws(Datadog.Failure) -> Datadog.GetMappingResponse
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Mapping: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Mapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/product-analytics"
        \.entity
        "mapping"
    }
}
