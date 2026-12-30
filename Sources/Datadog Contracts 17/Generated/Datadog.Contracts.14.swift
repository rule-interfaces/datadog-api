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

extension DatadogContracts17.V2.ReferenceTables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Uploads: Uploads.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts17.V2.ReferenceTables.Uploads.Request.Create) async throws(Datadog.Failure) -> Datadog.CreateUploadResponse
        }
    }
}

extension DatadogContracts17.V2.ReferenceTables.Uploads: HTTP.Interface {}

extension DatadogContracts17.V2.ReferenceTables.Uploads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/reference-tables/uploads"
        HTTP.Body.json(DatadogContracts17.V2.ReferenceTables.Uploads.Request.Create.self)
    }
}

extension DatadogContracts17.V2.ReferenceTables.Uploads {
    public enum Request {}
}

extension DatadogContracts17.V2.ReferenceTables.Uploads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateUploadRequestData?

        public init(data: Datadog.CreateUploadRequestData? = nil) {
            self.data = data
        }
    }
}
