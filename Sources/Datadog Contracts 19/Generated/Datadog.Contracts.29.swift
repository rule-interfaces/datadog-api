public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts19.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshot: Snapshot.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts19.V2.Snapshot.Request.Create) async throws(Datadog.Failure) -> Datadog.CreateSnapshotResponse
        }
    }
}

extension DatadogContracts19.V2.Snapshot: HTTP.Interface {}

extension DatadogContracts19.V2.Snapshot.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/snapshot"
        HTTP.Body.json(DatadogContracts19.V2.Snapshot.Request.Create.self)
    }
}

extension DatadogContracts19.V2.Snapshot {
    public enum Request {}
}

extension DatadogContracts19.V2.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateSnapshotDataRequest

        public init(data: Datadog.CreateSnapshotDataRequest) {
            self.data = data
        }
    }
}
