import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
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

extension DatadogContracts15.V2.OnCall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            var onCall: DatadogContracts15.V2.OnCall.Schedules.OnCall { get }
            var overrides: DatadogContracts15.V2.OnCall.Schedules.Overrides { get }
            var responders: DatadogContracts15.V2.OnCall.Schedules.Responders { get }
            func list(_ query: DatadogContracts15.V2.OnCall.Schedules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.Schedules
            func create(
                _ query: DatadogContracts15.V2.OnCall.Schedules.Request.CreateQuery,
                _ request: DatadogContracts15.V2.OnCall.Schedules.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.Schedule
            func get(scheduleId: String, _ query: DatadogContracts15.V2.OnCall.Schedules.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.Schedule
            func replace(
                scheduleId: String,
                _ query: DatadogContracts15.V2.OnCall.Schedules.Request.ReplaceQuery,
                _ request: DatadogContracts15.V2.OnCall.Schedules.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.Schedule
            func delete(scheduleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules: HTTP.Interface {}

extension DatadogContracts15.V2.OnCall.Schedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/schedules"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Schedules.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/schedules"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Schedules.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts15.V2.OnCall.Schedules.Request.Create.self)
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/schedules"
        \.scheduleId
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Schedules.Request.GetQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/on-call/schedules"
        \.scheduleId
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Schedules.Request.ReplaceQuery.self)
        HTTP.Body.json(DatadogContracts15.V2.OnCall.Schedules.Request.Replace.self)
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/on-call/schedules"
        \.scheduleId
    }
}

extension DatadogContracts15.V2.OnCall.Schedules {
    public enum Request {}
}

extension DatadogContracts15.V2.OnCall.Schedules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[query]")
        public var filterQuery: String?
        public var include: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, filterQuery: String? = nil, include: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.filterQuery = filterQuery
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ScheduleCreateRequestData

        public init(data: Datadog.ScheduleCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ScheduleUpdateRequestData

        public init(data: Datadog.ScheduleUpdateRequestData) {
            self.data = data
        }
    }
}
