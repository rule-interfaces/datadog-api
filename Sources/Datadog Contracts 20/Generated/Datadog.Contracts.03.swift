public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_2
public import Datadog_Types_20
public import Datadog_Types_21
public import Datadog_Types_24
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

extension DatadogContracts20.V2.Statuspages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Degradations: Degradations.Interface, Sendable {
        public protocol Interface {
            var backfill: DatadogContracts20.V2.Statuspages.Degradations.Backfill { get }
            var updates: DatadogContracts20.V2.Statuspages.Degradations.Updates { get }
            func list(_ query: DatadogContracts20.V2.Statuspages.Degradations.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.DegradationArray
            func create(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.Degradations.Request.CreateQuery,
                _ request: DatadogContracts20.V2.Statuspages.Degradations.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.Degradation
            func get(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                degradationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.Degradations.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.Degradation
            func update(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                degradationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.Degradations.Request.UpdateQuery,
                _ request: DatadogContracts20.V2.Statuspages.Degradations.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.Degradation
            func delete(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, degradationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Degradations: HTTP.Interface {}

extension DatadogContracts20.V2.Statuspages.Degradations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages/degradations"
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Degradations.Request.ListQuery.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Degradations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradations"
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Degradations.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts20.V2.Statuspages.Degradations.Request.Create.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Degradations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Degradations.Request.GetQuery.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Degradations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Degradations.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts20.V2.Statuspages.Degradations.Request.Update.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Degradations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Degradations {
    public enum Request {}
}

extension DatadogContracts20.V2.Statuspages.Degradations.Request {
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
        @Named("filter[source_id]")
        public var filterSourceId: String?

        public init(
            filterPageId: String? = nil,
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil,
            include: String? = nil,
            filterStatus: String? = nil,
            sort: String? = nil,
            filterSourceId: String? = nil
        ) {
            self.filterPageId = filterPageId
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.include = include
            self.filterStatus = filterStatus
            self.sort = sort
            self.filterSourceId = filterSourceId
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Degradations.Request {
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

extension DatadogContracts20.V2.Statuspages.Degradations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateDegradationRequestData?
        public var meta: Datadog.DegradationRequestMeta?

        public init(data: Datadog.CreateDegradationRequestData? = nil, meta: Datadog.DegradationRequestMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Degradations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Degradations.Request {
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

extension DatadogContracts20.V2.Statuspages.Degradations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchDegradationRequestData?
        public var meta: Datadog.DegradationRequestMeta?

        public init(data: Datadog.PatchDegradationRequestData? = nil, meta: Datadog.DegradationRequestMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
