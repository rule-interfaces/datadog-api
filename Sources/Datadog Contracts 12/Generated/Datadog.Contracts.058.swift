public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_21
public import Datadog_Types_24
public import Datadog_Types_4
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts12.V2.Statuspages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Maintenances: Maintenances.Interface, Sendable {
        public protocol Interface {
            var backfill: DatadogContracts12.V2.Statuspages.Maintenances.Backfill { get }
            var updates: DatadogContracts12.V2.Statuspages.Maintenances.Updates { get }
            func list(_ query: DatadogContracts12.V2.Statuspages.Maintenances.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MaintenanceArray
            func create(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.Maintenances.Request.CreateQuery,
                _ request: DatadogContracts12.V2.Statuspages.Maintenances.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.Maintenance
            func get(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                maintenanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.Maintenances.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.Maintenance
            func update(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                maintenanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.Maintenances.Request.UpdateQuery,
                _ request: DatadogContracts12.V2.Statuspages.Maintenances.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.Maintenance
        }
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances: HTTP.Interface {}

extension DatadogContracts12.V2.Statuspages.Maintenances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages/maintenances"
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.Maintenances.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "maintenances"
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.Maintenances.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts12.V2.Statuspages.Maintenances.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "maintenances"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.Maintenances.Request.GetQuery.self)
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "maintenances"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.Maintenances.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts12.V2.Statuspages.Maintenances.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances {
    public enum Request {}
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[page_id]")
        public var filterPageId: String?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        public var include: String?
        @Named("filter[status]")
        public var filterStatus: String?
        public var sort: String?

        public init(filterPageId: String? = nil, pageOffset: Int64? = nil, pageLimit: Int64? = nil, include: String? = nil, filterStatus: String? = nil, sort: String? = nil) {
            self.filterPageId = filterPageId
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.include = include
            self.filterStatus = filterStatus
            self.sort = sort
        }
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var notifySubscribers: Bool?
        public var include: String?

        public init(notifySubscribers: Bool? = nil, include: String? = nil) {
            self.notifySubscribers = notifySubscribers
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateMaintenanceRequestData?
        public var meta: Datadog.MaintenanceRequestMeta?

        public init(data: Datadog.CreateMaintenanceRequestData? = nil, meta: Datadog.MaintenanceRequestMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var notifySubscribers: Bool?
        public var include: String?

        public init(notifySubscribers: Bool? = nil, include: String? = nil) {
            self.notifySubscribers = notifySubscribers
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.Maintenances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchMaintenanceRequestData?
        public var meta: Datadog.MaintenanceRequestMeta?

        public init(data: Datadog.PatchMaintenanceRequestData? = nil, meta: Datadog.MaintenanceRequestMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
