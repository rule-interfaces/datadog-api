public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceSummaryWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var env: String
        public var service: String
        public var spanName: String
        public let type: Datadog.ServiceSummaryWidgetDefinition.TypeValue
        public var description: String?
        public var displayFormat: Datadog.ServiceSummaryWidgetDefinition.DisplayFormat?
        public var showBreakdown: Bool?
        public var showDistribution: Bool?
        public var showErrors: Bool?
        public var showHits: Bool?
        public var showLatency: Bool?
        public var showResourceList: Bool?
        public var sizeFormat: Datadog.ServiceSummaryWidgetDefinition.SizeFormat?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.ServiceSummaryWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            env: String,
            service: String,
            spanName: String,
            description: String? = nil,
            displayFormat: Datadog.ServiceSummaryWidgetDefinition.DisplayFormat? = nil,
            showBreakdown: Bool? = nil,
            showDistribution: Bool? = nil,
            showErrors: Bool? = nil,
            showHits: Bool? = nil,
            showLatency: Bool? = nil,
            showResourceList: Bool? = nil,
            sizeFormat: Datadog.ServiceSummaryWidgetDefinition.SizeFormat? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.ServiceSummaryWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.env = env
            self.service = service
            self.spanName = spanName
            self.description = description
            self.displayFormat = displayFormat
            self.showBreakdown = showBreakdown
            self.showDistribution = showDistribution
            self.showErrors = showErrors
            self.showHits = showHits
            self.showLatency = showLatency
            self.showResourceList = showResourceList
            self.sizeFormat = sizeFormat
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .traceService
        }

        private init(
            env: String,
            service: String,
            spanName: String,
            type: Datadog.ServiceSummaryWidgetDefinition.TypeValue,
            description: String?,
            displayFormat: Datadog.ServiceSummaryWidgetDefinition.DisplayFormat?,
            showBreakdown: Bool?,
            showDistribution: Bool?,
            showErrors: Bool?,
            showHits: Bool?,
            showLatency: Bool?,
            showResourceList: Bool?,
            sizeFormat: Datadog.ServiceSummaryWidgetDefinition.SizeFormat?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.ServiceSummaryWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.env = env
            self.service = service
            self.spanName = spanName
            self.type = type
            self.description = description
            self.displayFormat = displayFormat
            self.showBreakdown = showBreakdown
            self.showDistribution = showDistribution
            self.showErrors = showErrors
            self.showHits = showHits
            self.showLatency = showLatency
            self.showResourceList = showResourceList
            self.sizeFormat = sizeFormat
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.ServiceSummaryWidgetDefinition.DisplayFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "one_column": .oneColumn
            case "two_column": .twoColumn
            case "three_column": .threeColumn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneColumn: "one_column"
        case .twoColumn: "two_column"
        case .threeColumn: "three_column"
        case .other(let value): value
        }
    }
}

extension Datadog.ServiceSummaryWidgetDefinition.SizeFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "small": .small
            case "medium": .medium
            case "large": .large
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .small: "small"
        case .medium: "medium"
        case .large: "large"
        case .other(let value): value
        }
    }
}

extension Datadog.ServiceSummaryWidgetDefinition.TitleAlign {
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

extension Datadog.ServiceSummaryWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceSummaryWidgetDefinition {
    public enum DisplayFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneColumn
        case twoColumn
        case threeColumn
        case other(String)
    }
}

extension Datadog.ServiceSummaryWidgetDefinition {
    public enum SizeFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case small
        case medium
        case large
        case other(String)
    }
}

extension Datadog.ServiceSummaryWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.ServiceSummaryWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case traceService = "trace_service"
    }
}
