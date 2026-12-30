public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListStreamWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.ListStreamWidgetRequest]
        public let type: Datadog.ListStreamWidgetDefinition.TypeValue
        public var description: String?
        public var legendSize: String?
        public var showLegend: Bool?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.ListStreamWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.ListStreamWidgetRequest],
            description: String? = nil,
            legendSize: String? = nil,
            showLegend: Bool? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.ListStreamWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.description = description
            self.legendSize = legendSize
            self.showLegend = showLegend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .listStream
        }

        private init(
            requests: [Datadog.ListStreamWidgetRequest],
            type: Datadog.ListStreamWidgetDefinition.TypeValue,
            description: String?,
            legendSize: String?,
            showLegend: Bool?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.ListStreamWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.description = description
            self.legendSize = legendSize
            self.showLegend = showLegend
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.ListStreamWidgetDefinition.TitleAlign {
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

extension Datadog.ListStreamWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ListStreamWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.ListStreamWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listStream = "list_stream"
    }
}
