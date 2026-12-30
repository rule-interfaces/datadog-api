import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_12
public import Datadog_Types_13
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts3.V2.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppKeyRegistrations: AppKeyRegistrations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts3.V2.Actions.AppKeyRegistrations.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListAppKeyRegistrationsResponse
            func get(appKeyId: String) async throws(Datadog.Failure) -> Datadog.GetAppKeyRegistrationResponse
            func replace(appKeyId: String) async throws(Datadog.Failure) -> Datadog.RegisterAppKeyResponse
            func delete(appKeyId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Actions.AppKeyRegistrations: HTTP.Interface {}

extension DatadogContracts3.V2.Actions.AppKeyRegistrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/app_key_registrations"
        HTTP.Query.form(DatadogContracts3.V2.Actions.AppKeyRegistrations.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Actions.AppKeyRegistrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/app_key_registrations"
        \.appKeyId
    }
}

extension DatadogContracts3.V2.Actions.AppKeyRegistrations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/actions/app_key_registrations"
        \.appKeyId
    }
}

extension DatadogContracts3.V2.Actions.AppKeyRegistrations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/actions/app_key_registrations"
        \.appKeyId
    }
}

extension DatadogContracts3.V2.Actions.AppKeyRegistrations {
    public enum Request {}
}

extension DatadogContracts3.V2.Actions.AppKeyRegistrations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}
