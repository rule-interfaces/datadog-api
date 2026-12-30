public import Datadog_Types
public import Datadog_Types_20
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts16.V2.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deletion: Deletion.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Datadog.Failure) -> Datadog.AiGatewayDeletionReviewResponse
            func delete(id: String, _ query: DatadogContracts16.V2.Providers.Deletion.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.Providers.Deletion: HTTP.Interface {}

extension DatadogContracts16.V2.Providers.Deletion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/providers"
        \.id
        "deletion"
    }
}

extension DatadogContracts16.V2.Providers.Deletion.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/providers"
        \.id
        "deletion"
        HTTP.Query.form(DatadogContracts16.V2.Providers.Deletion.Request.DeleteQuery.self)
    }
}

extension DatadogContracts16.V2.Providers.Deletion {
    public enum Request {}
}

extension DatadogContracts16.V2.Providers.Deletion.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var version: String

        public init(version: String) {
            self.version = version
        }
    }
}
