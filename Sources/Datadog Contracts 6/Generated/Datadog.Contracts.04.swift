public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts6.V2.Cloudinventoryservice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Syncconfigs: Syncconfigs.Interface, Sendable {
        public protocol Interface {
            func update(_ request: DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs.Request.Update) async throws(Datadog.Failure) -> Datadog.CloudInventorySyncConfigResponse
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs: HTTP.Interface {}

extension DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cloudinventoryservice/syncconfigs"
        HTTP.Body.json(DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs.Request.Update.self)
    }
}

extension DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cloudinventoryservice/syncconfigs"
        \.id
    }
}

extension DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs {
    public enum Request {}
}

extension DatadogContracts6.V2.Cloudinventoryservice.Syncconfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpsertCloudInventorySyncConfigRequestData

        public init(data: Datadog.UpsertCloudInventorySyncConfigRequestData) {
            self.data = data
        }
    }
}
