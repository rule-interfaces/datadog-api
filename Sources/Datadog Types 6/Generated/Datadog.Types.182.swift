public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SLOWidgetDefinition.TypeValue
        public var viewType: String
        public var additionalQueryFilters: String?
        public var description: String?
        public var globalTimeTarget: String?
        public var showErrorBudget: Bool?
        public var sloId: String?
        public var timeWindows: [Datadog.SLOWidgetDefinition.TimeWindows]?
        public var title: String?
        public var titleAlign: Datadog.SLOWidgetDefinition.TitleAlign?
        public var titleSize: String?
        public var viewMode: Datadog.SLOWidgetDefinition.ViewMode?

        public init(
            viewType: String,
            additionalQueryFilters: String? = nil,
            description: String? = nil,
            globalTimeTarget: String? = nil,
            showErrorBudget: Bool? = nil,
            sloId: String? = nil,
            timeWindows: [Datadog.SLOWidgetDefinition.TimeWindows]? = nil,
            title: String? = nil,
            titleAlign: Datadog.SLOWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil,
            viewMode: Datadog.SLOWidgetDefinition.ViewMode? = nil
        ) {
            self.viewType = viewType
            self.additionalQueryFilters = additionalQueryFilters
            self.description = description
            self.globalTimeTarget = globalTimeTarget
            self.showErrorBudget = showErrorBudget
            self.sloId = sloId
            self.timeWindows = timeWindows
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.viewMode = viewMode
            self.type = .slo
        }

        private init(
            type: Datadog.SLOWidgetDefinition.TypeValue,
            viewType: String,
            additionalQueryFilters: String?,
            description: String?,
            globalTimeTarget: String?,
            showErrorBudget: Bool?,
            sloId: String?,
            timeWindows: [Datadog.SLOWidgetDefinition.TimeWindows]?,
            title: String?,
            titleAlign: Datadog.SLOWidgetDefinition.TitleAlign?,
            titleSize: String?,
            viewMode: Datadog.SLOWidgetDefinition.ViewMode?
        ) {
            self.type = type
            self.viewType = viewType
            self.additionalQueryFilters = additionalQueryFilters
            self.description = description
            self.globalTimeTarget = globalTimeTarget
            self.showErrorBudget = showErrorBudget
            self.sloId = sloId
            self.timeWindows = timeWindows
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.viewMode = viewMode
        }
    }
}

extension Datadog.SLOWidgetDefinition.TimeWindows {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "7d": ._7D
            case "30d": ._30D
            case "90d": ._90D
            case "week_to_date": .weekToDate
            case "previous_week": .previousWeek
            case "month_to_date": .monthToDate
            case "previous_month": .previousMonth
            case "global_time": .globalTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._7D: "7d"
        case ._30D: "30d"
        case ._90D: "90d"
        case .weekToDate: "week_to_date"
        case .previousWeek: "previous_week"
        case .monthToDate: "month_to_date"
        case .previousMonth: "previous_month"
        case .globalTime: "global_time"
        case .other(let value): value
        }
    }
}

extension Datadog.SLOWidgetDefinition.TitleAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "center": .center
            case "left": .left
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .center: "center"
        case .left: "left"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension Datadog.SLOWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SLOWidgetDefinition.ViewMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "overall": .overall
            case "component": .component
            case "both": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .overall: "overall"
        case .component: "component"
        case .both: "both"
        case .other(let value): value
        }
    }
}

extension Datadog.SLOWidgetDefinition {
    public enum TimeWindows: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _7D
        case _30D
        case _90D
        case weekToDate
        case previousWeek
        case monthToDate
        case previousMonth
        case globalTime
        case other(String)
    }
}

extension Datadog.SLOWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.SLOWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slo
    }
}

extension Datadog.SLOWidgetDefinition {
    public enum ViewMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case overall
        case component
        case both
        case other(String)
    }
}
