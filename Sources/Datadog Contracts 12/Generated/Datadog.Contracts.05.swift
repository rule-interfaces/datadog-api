public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_22
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventBridge: EventBridge.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AWSEventBridgeListResponse
            func create(_ request: DatadogContracts12.V2.Integration.Aws.EventBridge.Request.Create) async throws(Datadog.Failure) -> Datadog.AWSEventBridgeCreateResponse
            func delete(_ request: DatadogContracts12.V2.Integration.Aws.EventBridge.Request.Delete) async throws(Datadog.Failure) -> Datadog.AWSEventBridgeDeleteResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.EventBridge: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Aws.EventBridge.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/aws/event_bridge"
    }
}

extension DatadogContracts12.V2.Integration.Aws.EventBridge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/aws/event_bridge"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Aws.EventBridge.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Aws.EventBridge.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/aws/event_bridge"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Aws.EventBridge.Request.Delete.self)
    }
}

extension DatadogContracts12.V2.Integration.Aws.EventBridge {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Aws.EventBridge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSEventBridgeCreateRequestData

        public init(data: Datadog.AWSEventBridgeCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.EventBridge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSEventBridgeDeleteRequestData

        public init(data: Datadog.AWSEventBridgeDeleteRequestData) {
            self.data = data
        }
    }
}
