import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Datadog_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2.CurrentUser {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplicationKeys: ApplicationKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts7.V2.CurrentUser.ApplicationKeys.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListApplicationKeysResponse
            func create(_ request: DatadogContracts7.V2.CurrentUser.ApplicationKeys.Request.Create) async throws(Datadog.Failure) -> Datadog.ApplicationKeyResponse
            func get(appKeyId: String) async throws(Datadog.Failure) -> Datadog.ApplicationKeyResponse
            func update(appKeyId: String, _ request: DatadogContracts7.V2.CurrentUser.ApplicationKeys.Request.Update) async throws(Datadog.Failure) -> Datadog.ApplicationKeyResponse
            func delete(appKeyId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts7.V2.CurrentUser.ApplicationKeys: HTTP.Interface {}

extension DatadogContracts7.V2.CurrentUser.ApplicationKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/current_user/application_keys"
        HTTP.Query.form(DatadogContracts7.V2.CurrentUser.ApplicationKeys.Request.ListQuery.self)
    }
}

extension DatadogContracts7.V2.CurrentUser.ApplicationKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/current_user/application_keys"
        HTTP.Body.json(DatadogContracts7.V2.CurrentUser.ApplicationKeys.Request.Create.self)
    }
}

extension DatadogContracts7.V2.CurrentUser.ApplicationKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/current_user/application_keys"
        \.appKeyId
    }
}

extension DatadogContracts7.V2.CurrentUser.ApplicationKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/current_user/application_keys"
        \.appKeyId
        HTTP.Body.json(DatadogContracts7.V2.CurrentUser.ApplicationKeys.Request.Update.self)
    }
}

extension DatadogContracts7.V2.CurrentUser.ApplicationKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/current_user/application_keys"
        \.appKeyId
    }
}

extension DatadogContracts7.V2.CurrentUser.ApplicationKeys {
    public enum Request {}
}

extension DatadogContracts7.V2.CurrentUser.ApplicationKeys.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        public var filter: String?
        @Named("filter[created_at][start]")
        public var filterCreatedAtStart: String?
        @Named("filter[created_at][end]")
        public var filterCreatedAtEnd: String?
        public var include: String?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            sort: String? = nil,
            filter: String? = nil,
            filterCreatedAtStart: String? = nil,
            filterCreatedAtEnd: String? = nil,
            include: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filter = filter
            self.filterCreatedAtStart = filterCreatedAtStart
            self.filterCreatedAtEnd = filterCreatedAtEnd
            self.include = include
        }
    }
}

extension DatadogContracts7.V2.CurrentUser.ApplicationKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationKeyCreateData

        public init(data: Datadog.ApplicationKeyCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.CurrentUser.ApplicationKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationKeyUpdateData

        public init(data: Datadog.ApplicationKeyUpdateData) {
            self.data = data
        }
    }
}
