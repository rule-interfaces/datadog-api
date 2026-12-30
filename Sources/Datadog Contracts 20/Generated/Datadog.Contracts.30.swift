public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts20.V2.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Network: Network.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts20.V2.Synthetics.Tests.Network.Request.Create) async throws(Datadog.Failure) -> Datadog.SyntheticsNetworkTestResponse
            func get(publicId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsNetworkTestResponse
            func replace(publicId: String, _ request: DatadogContracts20.V2.Synthetics.Tests.Network.Request.Replace) async throws(Datadog.Failure) -> Datadog.SyntheticsNetworkTestResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Network: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Tests.Network.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/synthetics/tests/network"
        HTTP.Body.json(DatadogContracts20.V2.Synthetics.Tests.Network.Request.Create.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Network.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/synthetics/tests/network"
        \.publicId
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Network.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/synthetics/tests/network"
        \.publicId
        HTTP.Body.json(DatadogContracts20.V2.Synthetics.Tests.Network.Request.Replace.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Network {
    public enum Request {}
}

extension DatadogContracts20.V2.Synthetics.Tests.Network.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SyntheticsNetworkTestEdit

        public init(data: Datadog.SyntheticsNetworkTestEdit) {
            self.data = data
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Network.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SyntheticsNetworkTestEdit

        public init(data: Datadog.SyntheticsNetworkTestEdit) {
            self.data = data
        }
    }
}
