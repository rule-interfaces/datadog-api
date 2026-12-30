public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_20
public import Datadog_Types_23
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts20.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statuspages: Statuspages.Interface, Sendable {
        public protocol Interface {
            var degradations: DatadogContracts20.V2.Statuspages.Degradations { get }
            var maintenances: DatadogContracts20.V2.Statuspages.Maintenances { get }
            var accessPolicies: DatadogContracts20.V2.Statuspages.AccessPolicies { get }
            var components: DatadogContracts20.V2.Statuspages.Components { get }
            var degradationTemplates: DatadogContracts20.V2.Statuspages.DegradationTemplates { get }
            var maintenanceTemplates: DatadogContracts20.V2.Statuspages.MaintenanceTemplates { get }
            func list(_ query: DatadogContracts20.V2.Statuspages.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.StatusPageArray
            func create(_ query: DatadogContracts20.V2.Statuspages.Request.CreateQuery, _ request: DatadogContracts20.V2.Statuspages.Request.Create) async throws(Datadog.Failure) -> Datadog.StatusPage
            func get(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: DatadogContracts20.V2.Statuspages.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.StatusPage
            func update(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.Request.UpdateQuery,
                _ request: DatadogContracts20.V2.Statuspages.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.StatusPage
            func delete(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func publish(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func unpublish(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts20.V2.Statuspages: HTTP.Interface {}

extension DatadogContracts20.V2.Statuspages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages"
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Request.ListQuery.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/statuspages"
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts20.V2.Statuspages.Request.Create.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/statuspages/degradations", "api/v2/statuspages/maintenances")
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Request.GetQuery.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts20.V2.Statuspages.Request.Update.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Publish: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "publish"
    }
}

extension DatadogContracts20.V2.Statuspages.Unpublish: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "unpublish"
    }
}

extension DatadogContracts20.V2.Statuspages {
    public enum Request {}
}

extension DatadogContracts20.V2.Statuspages.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[domain_prefix]")
        public var filterDomainPrefix: String?
        @Named("filter[name]")
        public var filterName: String?
        public var include: String?

        public init(pageOffset: Int64? = nil, pageLimit: Int64? = nil, filterDomainPrefix: String? = nil, filterName: String? = nil, include: String? = nil) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.filterDomainPrefix = filterDomainPrefix
            self.filterName = filterName
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateStatusPageRequestData?

        public init(data: Datadog.CreateStatusPageRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var deleteSubscribers: Bool?
        public var include: String?

        public init(deleteSubscribers: Bool? = nil, include: String? = nil) {
            self.deleteSubscribers = deleteSubscribers
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchStatusPageRequestData?

        public init(data: Datadog.PatchStatusPageRequestData? = nil) {
            self.data = data
        }
    }
}
