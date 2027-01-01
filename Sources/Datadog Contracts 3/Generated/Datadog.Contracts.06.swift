public import Datadog_Types
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts3.V2.Deletion.Requests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func replace(id: String) async throws(Datadog.Failure) -> Datadog.CancelDataDeletionResponseBody
        }
    }
}

extension DatadogContracts3.V2.Deletion.Requests.Cancel: HTTP.Interface {}

extension DatadogContracts3.V2.Deletion.Requests.Cancel.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/deletion/requests"
        \.id
        "cancel"
    }
}
