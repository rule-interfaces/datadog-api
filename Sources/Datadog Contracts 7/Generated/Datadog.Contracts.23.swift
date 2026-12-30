public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.Deletion {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Data: Data.Interface, Sendable {
        public protocol Interface {
            func update(product: String, _ request: DatadogContracts7.V2.Deletion.Data.Request.Update) async throws(Datadog.Failure) -> Datadog.CreateDataDeletionResponseBody
        }
    }
}

extension DatadogContracts7.V2.Deletion.Data: HTTP.Interface {}

extension DatadogContracts7.V2.Deletion.Data.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/deletion/data"
        \.product
        HTTP.Body.json(DatadogContracts7.V2.Deletion.Data.Request.Update.self)
    }
}

extension DatadogContracts7.V2.Deletion.Data {
    public enum Request {}
}

extension DatadogContracts7.V2.Deletion.Data.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateDataDeletionRequestBodyData

        public init(data: Datadog.CreateDataDeletionRequestBodyData) {
            self.data = data
        }
    }
}
