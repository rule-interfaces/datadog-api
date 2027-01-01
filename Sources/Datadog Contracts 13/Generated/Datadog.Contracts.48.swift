public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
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

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Widgets: Widgets.Interface, Sendable {
        public protocol Interface {
            func get(experienceType: String, _ query: DatadogContracts13.V2.Widgets.Request.GetExperienceTypeQuery) async throws(Datadog.Failure) -> Datadog.WidgetListResponse
            func update(experienceType: String, _ request: DatadogContracts13.V2.Widgets.Request.Update) async throws(Datadog.Failure) -> Datadog.WidgetResponse
            func get(experienceType: String, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.WidgetResponse
            func replace(
                experienceType: String,
                uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts13.V2.Widgets.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.WidgetResponse
            func delete(experienceType: String, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Widgets: HTTP.Interface {}

extension DatadogContracts13.V2.Widgets.GetExperienceTypeQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/widgets"
        \.experienceType
        HTTP.Query.form(DatadogContracts13.V2.Widgets.Request.GetExperienceTypeQuery.self)
    }
}

extension DatadogContracts13.V2.Widgets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/widgets"
        \.experienceType
        HTTP.Body.json(DatadogContracts13.V2.Widgets.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Widgets.GetExperienceTypeUuid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/widgets"
        \.experienceType
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts13.V2.Widgets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/widgets"
        \.experienceType
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts13.V2.Widgets.Request.Replace.self)
    }
}

extension DatadogContracts13.V2.Widgets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/widgets"
        \.experienceType
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts13.V2.Widgets {
    public enum Request {}
}

extension DatadogContracts13.V2.Widgets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetExperienceTypeQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[widgetType]")
        public var filterWidgetType: DatadogContracts13.V2.Widgets.Request.GetExperienceTypeQuery.FilterWidgetType?
        @Named("filter[creatorHandle]")
        public var filterCreatorHandle: String?
        @Named("filter[isFavorited]")
        public var filterIsFavorited: Bool?
        @Named("filter[title]")
        public var filterTitle: String?
        @Named("filter[tags]")
        public var filterTags: String?
        public var sort: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?

        public init(
            filterWidgetType: DatadogContracts13.V2.Widgets.Request.GetExperienceTypeQuery.FilterWidgetType? = nil,
            filterCreatorHandle: String? = nil,
            filterIsFavorited: Bool? = nil,
            filterTitle: String? = nil,
            filterTags: String? = nil,
            sort: String? = nil,
            pageNumber: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.filterWidgetType = filterWidgetType
            self.filterCreatorHandle = filterCreatorHandle
            self.filterIsFavorited = filterIsFavorited
            self.filterTitle = filterTitle
            self.filterTags = filterTags
            self.sort = sort
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension DatadogContracts13.V2.Widgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateOrUpdateWidgetRequestData

        public init(data: Datadog.CreateOrUpdateWidgetRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Widgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateOrUpdateWidgetRequestData

        public init(data: Datadog.CreateOrUpdateWidgetRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Widgets.Request.GetExperienceTypeQuery.FilterWidgetType {
    public var description: String { rawValue }
}

extension DatadogContracts13.V2.Widgets.Request.GetExperienceTypeQuery {
    public enum FilterWidgetType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case barChart = "bar_chart"
        case change
        case cloudCostSummary = "cloud_cost_summary"
        case cohort
        case funnel
        case geomap
        case listStream = "list_stream"
        case queryTable = "query_table"
        case queryValue = "query_value"
        case retentionCurve = "retention_curve"
        case sankey
        case sunburst
        case timeseries
        case toplist
        case treemap
    }
}
