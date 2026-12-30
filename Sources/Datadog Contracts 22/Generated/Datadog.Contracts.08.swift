public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_2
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

extension DatadogContracts22.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboard: Dashboard.Interface, Sendable {
        public protocol Interface {
            var lists: DatadogContracts22.V1.Dashboard.Lists { get }
            var `public`: DatadogContracts22.V1.Dashboard.Public { get }
            func list(_ query: DatadogContracts22.V1.Dashboard.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.DashboardSummary
            func create(_ request: DatadogContracts22.V1.Dashboard.Request.Create) async throws(Datadog.Failure) -> Datadog.Dashboard
            func update(_ request: DatadogContracts22.V1.Dashboard.Request.Update) async throws(Datadog.Failure)
            func delete(_ request: DatadogContracts22.V1.Dashboard.Request.DeleteRequest) async throws(Datadog.Failure)
            func get(dashboardId: String) async throws(Datadog.Failure) -> Datadog.Dashboard
            func replace(dashboardId: String, _ request: DatadogContracts22.V1.Dashboard.Request.Replace) async throws(Datadog.Failure) -> Datadog.Dashboard
            func delete(dashboardId: String) async throws(Datadog.Failure) -> Datadog.DashboardDeleteResponse
        }
    }
}

extension DatadogContracts22.V1.Dashboard: HTTP.Interface {}

extension DatadogContracts22.V1.Dashboard.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dashboard"
        HTTP.Query.form(DatadogContracts22.V1.Dashboard.Request.ListQuery.self)
    }
}

extension DatadogContracts22.V1.Dashboard.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/dashboard"
        HTTP.Body.json(DatadogContracts22.V1.Dashboard.Request.Create.self)
    }
}

extension DatadogContracts22.V1.Dashboard.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/dashboard"
        HTTP.Body.json(DatadogContracts22.V1.Dashboard.Request.Update.self)
    }
}

extension DatadogContracts22.V1.Dashboard.DeleteRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/dashboard"
        HTTP.Body.json(DatadogContracts22.V1.Dashboard.Request.DeleteRequest.self)
    }
}

extension DatadogContracts22.V1.Dashboard.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dashboard"
        \.dashboardId
    }
}

extension DatadogContracts22.V1.Dashboard.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/dashboard"
        \.dashboardId
        HTTP.Body.json(DatadogContracts22.V1.Dashboard.Request.Replace.self)
    }
}

extension DatadogContracts22.V1.Dashboard.DeleteDashboardId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/dashboard"
        \.dashboardId
    }
}

extension DatadogContracts22.V1.Dashboard {
    public enum Request {}
}

extension DatadogContracts22.V1.Dashboard.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[shared]")
        public var filterShared: Bool?
        @Named("filter[deleted]")
        public var filterDeleted: Bool?
        public var count: Int64?
        public var start: Int64?

        public init(filterShared: Bool? = nil, filterDeleted: Bool? = nil, count: Int64? = nil, start: Int64? = nil) {
            self.filterShared = filterShared
            self.filterDeleted = filterDeleted
            self.count = count
            self.start = start
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var layoutType: DatadogContracts22.V1.Dashboard.Request.Create.LayoutType
        public var title: String
        public var widgets: [Datadog.Widget]
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var authorHandle: String?
        public var authorName: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var defaultTimeframe: Datadog.DashboardDefaultTimeframeSetting?
        public var description: String?
        public var experienceType: DatadogContracts22.V1.Dashboard.Request.Create.ExperienceType?
        public var id: String?
        public var isReadOnly: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notifyList: [String]?
        public var reflowType: DatadogContracts22.V1.Dashboard.Request.Create.ReflowType?
        public var restrictedRoles: [String]?
        public var tabs: [Datadog.DashboardTab]?
        public var tags: [String]?
        public var templateVariablePresets: [Datadog.DashboardTemplateVariablePreset]?
        public var templateVariables: [Datadog.DashboardTemplateVariable]?
        public var url: String?

        public init(
            layoutType: DatadogContracts22.V1.Dashboard.Request.Create.LayoutType,
            title: String,
            widgets: [Datadog.Widget],
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            authorHandle: String? = nil,
            authorName: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultTimeframe: Datadog.DashboardDefaultTimeframeSetting? = nil,
            description: String? = nil,
            experienceType: DatadogContracts22.V1.Dashboard.Request.Create.ExperienceType? = nil,
            id: String? = nil,
            isReadOnly: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notifyList: [String]? = nil,
            reflowType: DatadogContracts22.V1.Dashboard.Request.Create.ReflowType? = nil,
            restrictedRoles: [String]? = nil,
            tabs: [Datadog.DashboardTab]? = nil,
            tags: [String]? = nil,
            templateVariablePresets: [Datadog.DashboardTemplateVariablePreset]? = nil,
            templateVariables: [Datadog.DashboardTemplateVariable]? = nil,
            url: String? = nil
        ) {
            self.layoutType = layoutType
            self.title = title
            self.widgets = widgets
            self.archivedAt = archivedAt
            self.authorHandle = authorHandle
            self.authorName = authorName
            self.createdAt = createdAt
            self.defaultTimeframe = defaultTimeframe
            self.description = description
            self.experienceType = experienceType
            self.id = id
            self.isReadOnly = isReadOnly
            self.modifiedAt = modifiedAt
            self.notifyList = notifyList
            self.reflowType = reflowType
            self.restrictedRoles = restrictedRoles
            self.tabs = tabs
            self.tags = tags
            self.templateVariablePresets = templateVariablePresets
            self.templateVariables = templateVariables
            self.url = url
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DashboardBulkActionData]

        public init(data: [Datadog.DashboardBulkActionData]) {
            self.data = data
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRequest: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DashboardBulkActionData]

        public init(data: [Datadog.DashboardBulkActionData]) {
            self.data = data
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var layoutType: DatadogContracts22.V1.Dashboard.Request.Replace.LayoutType
        public var title: String
        public var widgets: [Datadog.Widget]
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var authorHandle: String?
        public var authorName: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var defaultTimeframe: Datadog.DashboardDefaultTimeframeSetting?
        public var description: String?
        public var experienceType: DatadogContracts22.V1.Dashboard.Request.Replace.ExperienceType?
        public var id: String?
        public var isReadOnly: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notifyList: [String]?
        public var reflowType: DatadogContracts22.V1.Dashboard.Request.Replace.ReflowType?
        public var restrictedRoles: [String]?
        public var tabs: [Datadog.DashboardTab]?
        public var tags: [String]?
        public var templateVariablePresets: [Datadog.DashboardTemplateVariablePreset]?
        public var templateVariables: [Datadog.DashboardTemplateVariable]?
        public var url: String?

        public init(
            layoutType: DatadogContracts22.V1.Dashboard.Request.Replace.LayoutType,
            title: String,
            widgets: [Datadog.Widget],
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            authorHandle: String? = nil,
            authorName: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultTimeframe: Datadog.DashboardDefaultTimeframeSetting? = nil,
            description: String? = nil,
            experienceType: DatadogContracts22.V1.Dashboard.Request.Replace.ExperienceType? = nil,
            id: String? = nil,
            isReadOnly: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notifyList: [String]? = nil,
            reflowType: DatadogContracts22.V1.Dashboard.Request.Replace.ReflowType? = nil,
            restrictedRoles: [String]? = nil,
            tabs: [Datadog.DashboardTab]? = nil,
            tags: [String]? = nil,
            templateVariablePresets: [Datadog.DashboardTemplateVariablePreset]? = nil,
            templateVariables: [Datadog.DashboardTemplateVariable]? = nil,
            url: String? = nil
        ) {
            self.layoutType = layoutType
            self.title = title
            self.widgets = widgets
            self.archivedAt = archivedAt
            self.authorHandle = authorHandle
            self.authorName = authorName
            self.createdAt = createdAt
            self.defaultTimeframe = defaultTimeframe
            self.description = description
            self.experienceType = experienceType
            self.id = id
            self.isReadOnly = isReadOnly
            self.modifiedAt = modifiedAt
            self.notifyList = notifyList
            self.reflowType = reflowType
            self.restrictedRoles = restrictedRoles
            self.tabs = tabs
            self.tags = tags
            self.templateVariablePresets = templateVariablePresets
            self.templateVariables = templateVariables
            self.url = url
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Create.ExperienceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "product_analytics": .productAnalytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .productAnalytics: "product_analytics"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Create.LayoutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ordered": .ordered
            case "free": .free
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ordered: "ordered"
        case .free: "free"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Create.ReflowType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Create {
    public enum ExperienceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case productAnalytics
        case other(String)
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Create {
    public enum LayoutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ordered
        case free
        case other(String)
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Create {
    public enum ReflowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case fixed
        case other(String)
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Replace.ExperienceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "product_analytics": .productAnalytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .productAnalytics: "product_analytics"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Replace.LayoutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ordered": .ordered
            case "free": .free
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ordered: "ordered"
        case .free: "free"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Replace.ReflowType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Replace {
    public enum ExperienceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case productAnalytics
        case other(String)
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Replace {
    public enum LayoutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ordered
        case free
        case other(String)
    }
}

extension DatadogContracts22.V1.Dashboard.Request.Replace {
    public enum ReflowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case fixed
        case other(String)
    }
}
