public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts15.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelGroups: ModelGroups.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AiGatewayModelGroupListResponse
            func create(_ request: DatadogContracts15.V2.ModelGroups.Request.Create) async throws(Datadog.Failure) -> Datadog.AiGatewayModelGroupResponse
            func get(id: String) async throws(Datadog.Failure) -> Datadog.AiGatewayModelGroupResponse
            func update(id: String, _ request: DatadogContracts15.V2.ModelGroups.Request.Update) async throws(Datadog.Failure) -> Datadog.AiGatewayModelGroupResponse
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.ModelGroups: HTTP.Interface {}

extension DatadogContracts15.V2.ModelGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-groups"
    }
}

extension DatadogContracts15.V2.ModelGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/model-groups"
        HTTP.Body.json(DatadogContracts15.V2.ModelGroups.Request.Create.self)
    }
}

extension DatadogContracts15.V2.ModelGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-groups"
        \.id
    }
}

extension DatadogContracts15.V2.ModelGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/model-groups"
        \.id
        HTTP.Body.json(DatadogContracts15.V2.ModelGroups.Request.Update.self)
    }
}

extension DatadogContracts15.V2.ModelGroups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/model-groups"
        \.id
    }
}

extension DatadogContracts15.V2.ModelGroups {
    public enum Request {}
}

extension DatadogContracts15.V2.ModelGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelGroupCreateData

        public init(data: Datadog.AiGatewayModelGroupCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.ModelGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelGroupUpdateData

        public init(data: Datadog.AiGatewayModelGroupUpdateData) {
            self.data = data
        }
    }
}
