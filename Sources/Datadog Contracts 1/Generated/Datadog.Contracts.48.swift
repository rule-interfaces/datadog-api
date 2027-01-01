public import Datadog_Types
public import Datadog_Types_17
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts1.V2.AppBuilder {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blueprints: Blueprints.Interface, Sendable {
        public protocol Interface {
            var integrationId: DatadogContracts1.V2.AppBuilder.Blueprints.IntegrationId { get }
            var slugs: DatadogContracts1.V2.AppBuilder.Blueprints.Slugs { get }
            func list(_ query: DatadogContracts1.V2.AppBuilder.Blueprints.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListBlueprintsResponse
        }
    }
}

extension DatadogContracts1.V2.AppBuilder.Blueprints: HTTP.Interface {}

extension DatadogContracts1.V2.AppBuilder.Blueprints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/app-builder/blueprints"
        HTTP.Query.form(DatadogContracts1.V2.AppBuilder.Blueprints.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.AppBuilder.Blueprints {
    public enum Request {}
}

extension DatadogContracts1.V2.AppBuilder.Blueprints.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var limit: Int64?
        public var page: Int64?

        public init(limit: Int64? = nil, page: Int64? = nil) {
            self.limit = limit
            self.page = page
        }
    }
}
