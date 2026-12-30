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

extension DatadogContracts17.V2.RoutingRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deletion: Deletion.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts17.V2.RoutingRules.Deletion.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.AiGatewayDeletionReviewResponse
            func delete(_ query: DatadogContracts17.V2.RoutingRules.Deletion.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.RoutingRules.Deletion: HTTP.Interface {}

extension DatadogContracts17.V2.RoutingRules.Deletion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/routing-rules/deletion"
        HTTP.Query.form(DatadogContracts17.V2.RoutingRules.Deletion.Request.GetQuery.self)
    }
}

extension DatadogContracts17.V2.RoutingRules.Deletion.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/routing-rules/deletion"
        HTTP.Query.form(DatadogContracts17.V2.RoutingRules.Deletion.Request.DeleteQuery.self)
    }
}

extension DatadogContracts17.V2.RoutingRules.Deletion {
    public enum Request {}
}

extension DatadogContracts17.V2.RoutingRules.Deletion.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var slug: String

        public init(slug: String) {
            self.slug = slug
        }
    }
}

extension DatadogContracts17.V2.RoutingRules.Deletion.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var slug: String
        public var version: String

        public init(slug: String, version: String) {
            self.slug = slug
            self.version = version
        }
    }
}
