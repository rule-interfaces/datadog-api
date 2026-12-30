import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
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

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Powerpacks: Powerpacks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.Powerpacks.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListPowerpacksResponse
            func create(_ request: DatadogContracts16.V2.Powerpacks.Request.Create) async throws(Datadog.Failure) -> Datadog.PowerpackResponse
            func get(powerpackId: String) async throws(Datadog.Failure) -> Datadog.PowerpackResponse
            func update(powerpackId: String, _ request: DatadogContracts16.V2.Powerpacks.Request.Update) async throws(Datadog.Failure) -> Datadog.PowerpackResponse
            func delete(powerpackId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.Powerpacks: HTTP.Interface {}

extension DatadogContracts16.V2.Powerpacks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/powerpacks"
        HTTP.Query.form(DatadogContracts16.V2.Powerpacks.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.Powerpacks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/powerpacks"
        HTTP.Body.json(DatadogContracts16.V2.Powerpacks.Request.Create.self)
    }
}

extension DatadogContracts16.V2.Powerpacks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/powerpacks"
        \.powerpackId
    }
}

extension DatadogContracts16.V2.Powerpacks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/powerpacks"
        \.powerpackId
        HTTP.Body.json(DatadogContracts16.V2.Powerpacks.Request.Update.self)
    }
}

extension DatadogContracts16.V2.Powerpacks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/powerpacks"
        \.powerpackId
    }
}

extension DatadogContracts16.V2.Powerpacks {
    public enum Request {}
}

extension DatadogContracts16.V2.Powerpacks.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?

        public init(pageLimit: Int64? = nil, pageOffset: Int64? = nil) {
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
        }
    }
}

extension DatadogContracts16.V2.Powerpacks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PowerpackData?

        public init(data: Datadog.PowerpackData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.Powerpacks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PowerpackData?

        public init(data: Datadog.PowerpackData? = nil) {
            self.data = data
        }
    }
}
