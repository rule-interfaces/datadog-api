public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventBridge: EventBridge.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.V1AWSEventBridgeListResponse
            func create(_ request: DatadogContracts22.V1.Integration.Aws.EventBridge.Request.Create) async throws(Datadog.Failure) -> Datadog.V1AWSEventBridgeCreateResponse
            func delete(_ request: DatadogContracts22.V1.Integration.Aws.EventBridge.Request.Delete) async throws(Datadog.Failure) -> Datadog.V1AWSEventBridgeDeleteResponse
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.EventBridge: HTTP.Interface {}

extension DatadogContracts22.V1.Integration.Aws.EventBridge.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/aws/event_bridge"
    }
}

extension DatadogContracts22.V1.Integration.Aws.EventBridge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/aws/event_bridge"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Aws.EventBridge.Request.Create.self)
    }
}

extension DatadogContracts22.V1.Integration.Aws.EventBridge.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/integration/aws/event_bridge"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Aws.EventBridge.Request.Delete.self)
    }
}

extension DatadogContracts22.V1.Integration.Aws.EventBridge {
    public enum Request {}
}

extension DatadogContracts22.V1.Integration.Aws.EventBridge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var createEventBus: Bool?
        public var eventGeneratorName: String?
        public var region: String?

        public init(accountId: String? = nil, createEventBus: Bool? = nil, eventGeneratorName: String? = nil, region: String? = nil) {
            self.accountId = accountId
            self.createEventBus = createEventBus
            self.eventGeneratorName = eventGeneratorName
            self.region = region
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.EventBridge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var eventGeneratorName: String?
        public var region: String?

        public init(accountId: String? = nil, eventGeneratorName: String? = nil, region: String? = nil) {
            self.accountId = accountId
            self.eventGeneratorName = eventGeneratorName
            self.region = region
        }
    }
}
