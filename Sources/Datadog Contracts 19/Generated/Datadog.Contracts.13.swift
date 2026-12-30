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

extension DatadogContracts19.V2.ServiceAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplicationKeys: ApplicationKeys.Interface, Sendable {
        public protocol Interface {
            func list(serviceAccountId: String, _ query: DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListApplicationKeysResponse
            func create(serviceAccountId: String, _ request: DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Request.Create) async throws(Datadog.Failure) -> Datadog.ApplicationKeyResponse
            func get(serviceAccountId: String, appKeyId: String) async throws(Datadog.Failure) -> Datadog.PartialApplicationKeyResponse
            func update(
                serviceAccountId: String,
                appKeyId: String,
                _ request: DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.PartialApplicationKeyResponse
            func delete(serviceAccountId: String, appKeyId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts19.V2.ServiceAccounts.ApplicationKeys: HTTP.Interface {}

extension DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/service_accounts"
        \.serviceAccountId
        "application_keys"
        HTTP.Query.form(DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Request.ListQuery.self)
    }
}

extension DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/service_accounts"
        \.serviceAccountId
        "application_keys"
        HTTP.Body.json(DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Request.Create.self)
    }
}

extension DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/service_accounts"
        \.serviceAccountId
        "application_keys"
        \.appKeyId
    }
}

extension DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/service_accounts"
        \.serviceAccountId
        "application_keys"
        \.appKeyId
        HTTP.Body.json(DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Request.Update.self)
    }
}

extension DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/service_accounts"
        \.serviceAccountId
        "application_keys"
        \.appKeyId
    }
}

extension DatadogContracts19.V2.ServiceAccounts.ApplicationKeys {
    public enum Request {}
}

extension DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Request {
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

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filter: String? = nil, filterCreatedAtStart: String? = nil, filterCreatedAtEnd: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filter = filter
            self.filterCreatedAtStart = filterCreatedAtStart
            self.filterCreatedAtEnd = filterCreatedAtEnd
        }
    }
}

extension DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationKeyCreateData

        public init(data: Datadog.ApplicationKeyCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationKeyUpdateData

        public init(data: Datadog.ApplicationKeyUpdateData) {
            self.data = data
        }
    }
}
