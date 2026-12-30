public import Coder
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dashboard: Hashable, Sendable, JSON.Coded {
        public var layoutType: Datadog.Dashboard.LayoutType
        public var title: String
        public var widgets: [Datadog.Widget]
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var authorHandle: String?
        public var authorName: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var defaultTimeframe: Datadog.DashboardDefaultTimeframeSetting?
        public var description: String?
        public var experienceType: Datadog.Dashboard.ExperienceType?
        public var id: String?
        public var isReadOnly: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notifyList: [String]?
        public var reflowType: Datadog.Dashboard.ReflowType?
        public var restrictedRoles: [String]?
        public var tabs: [Datadog.DashboardTab]?
        public var tags: [String]?
        public var templateVariablePresets: [Datadog.DashboardTemplateVariablePreset]?
        public var templateVariables: [Datadog.DashboardTemplateVariable]?
        public var url: String?

        public init(
            layoutType: Datadog.Dashboard.LayoutType,
            title: String,
            widgets: [Datadog.Widget],
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            authorHandle: String? = nil,
            authorName: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultTimeframe: Datadog.DashboardDefaultTimeframeSetting? = nil,
            description: String? = nil,
            experienceType: Datadog.Dashboard.ExperienceType? = nil,
            id: String? = nil,
            isReadOnly: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notifyList: [String]? = nil,
            reflowType: Datadog.Dashboard.ReflowType? = nil,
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

extension Datadog.Dashboard.ExperienceType {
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

extension Datadog.Dashboard.LayoutType {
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

extension Datadog.Dashboard.ReflowType {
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

extension Datadog.Dashboard {
    public enum ExperienceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case productAnalytics
        case other(String)
    }
}

extension Datadog.Dashboard {
    public enum LayoutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ordered
        case free
        case other(String)
    }
}

extension Datadog.Dashboard {
    public enum ReflowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case fixed
        case other(String)
    }
}
