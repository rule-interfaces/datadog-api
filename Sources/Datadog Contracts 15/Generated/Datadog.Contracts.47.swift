public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension DatadogContracts15.V2.OnCall.Schedules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Overrides: Overrides.Interface, Sendable {
        public protocol Interface {
            func list(scheduleId: String, _ query: DatadogContracts15.V2.OnCall.Schedules.Overrides.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.Overrides
            func create(
                scheduleId: String,
                _ query: DatadogContracts15.V2.OnCall.Schedules.Overrides.Request.CreateQuery,
                _ request: DatadogContracts15.V2.OnCall.Schedules.Overrides.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.OverrideCreateResponse
            func delete(scheduleId: String, overrideId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Overrides: HTTP.Interface {}

extension DatadogContracts15.V2.OnCall.Schedules.Overrides.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/schedules"
        \.scheduleId
        "overrides"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Schedules.Overrides.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Overrides.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/schedules"
        \.scheduleId
        "overrides"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Schedules.Overrides.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts15.V2.OnCall.Schedules.Overrides.Request.Create.self)
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Overrides.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/on-call/schedules"
        \.scheduleId
        "overrides"
        \.overrideId
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Overrides {
    public enum Request {}
}

extension DatadogContracts15.V2.OnCall.Schedules.Overrides.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[start]")
        public var filterStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("filter[end]")
        public var filterEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var include: String?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(
            filterStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            filterEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            include: String? = nil,
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil
        ) {
            self.filterStart = filterStart
            self.filterEnd = filterEnd
            self.include = include
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Overrides.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Overrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CreateOverrideRequestData]

        public init(data: [Datadog.CreateOverrideRequestData]) {
            self.data = data
        }
    }
}
