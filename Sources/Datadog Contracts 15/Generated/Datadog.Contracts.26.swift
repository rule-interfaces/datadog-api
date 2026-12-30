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
    public struct Interfaces: Interfaces.Interface, Sendable {
        public protocol Interface {
            func get(interfaceId: String) async throws(Datadog.Failure) -> Datadog.ListInterfaceTagsResponse
            func update(interfaceId: String, _ request: DatadogContracts15.V2.Ndm.Tags.Interfaces.Request.Update) async throws(Datadog.Failure) -> Datadog.ListInterfaceTagsResponse
        }
    }
}

extension DatadogContracts15.V2.Ndm.Tags.Interfaces: HTTP.Interface {}

extension DatadogContracts15.V2.Ndm.Tags.Interfaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/ndm/tags/interfaces"
        \.interfaceId
    }
}

extension DatadogContracts15.V2.Ndm.Tags.Interfaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/ndm/tags/interfaces"
        \.interfaceId
        HTTP.Body.json(DatadogContracts15.V2.Ndm.Tags.Interfaces.Request.Update.self)
    }
}

extension DatadogContracts15.V2.Ndm.Tags.Interfaces {
    public enum Request {}
}

extension DatadogContracts15.V2.Ndm.Tags.Interfaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ListInterfaceTagsResponseData?

        public init(data: Datadog.ListInterfaceTagsResponseData? = nil) {
            self.data = data
        }
    }
}
