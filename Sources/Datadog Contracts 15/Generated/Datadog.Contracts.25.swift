public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts15.V2.Ndm.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            func get(deviceId: String) async throws(Datadog.Failure) -> Datadog.ListTagsResponse
            func update(deviceId: String, _ request: DatadogContracts15.V2.Ndm.Tags.Devices.Request.Update) async throws(Datadog.Failure) -> Datadog.ListTagsResponse
        }
    }
}

extension DatadogContracts15.V2.Ndm.Tags.Devices: HTTP.Interface {}

extension DatadogContracts15.V2.Ndm.Tags.Devices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/ndm/tags/devices"
        \.deviceId
    }
}

extension DatadogContracts15.V2.Ndm.Tags.Devices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/ndm/tags/devices"
        \.deviceId
        HTTP.Body.json(DatadogContracts15.V2.Ndm.Tags.Devices.Request.Update.self)
    }
}

extension DatadogContracts15.V2.Ndm.Tags.Devices {
    public enum Request {}
}

extension DatadogContracts15.V2.Ndm.Tags.Devices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ListTagsResponseData?

        public init(data: Datadog.ListTagsResponseData? = nil) {
            self.data = data
        }
    }
}
