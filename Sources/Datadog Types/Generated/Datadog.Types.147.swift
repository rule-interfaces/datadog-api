public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_3
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeomapWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.GeomapWidgetRequest]
        public var style: Datadog.GeomapWidgetDefinitionStyle
        public let type: Datadog.GeomapWidgetDefinition.TypeValue
        public var view: Datadog.GeomapWidgetDefinitionView
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.GeomapWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.GeomapWidgetRequest],
            style: Datadog.GeomapWidgetDefinitionStyle,
            view: Datadog.GeomapWidgetDefinitionView,
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.GeomapWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.style = style
            self.view = view
            self.customLinks = customLinks
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .geomap
        }

        private init(
            requests: [Datadog.GeomapWidgetRequest],
            style: Datadog.GeomapWidgetDefinitionStyle,
            type: Datadog.GeomapWidgetDefinition.TypeValue,
            view: Datadog.GeomapWidgetDefinitionView,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.GeomapWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.style = style
            self.type = type
            self.view = view
            self.customLinks = customLinks
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.GeomapWidgetDefinition.TitleAlign {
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

extension Datadog.GeomapWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GeomapWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.GeomapWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geomap
    }
}
