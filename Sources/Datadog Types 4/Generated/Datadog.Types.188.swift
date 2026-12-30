public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ImageWidgetDefinition.TypeValue
        public var url: String
        public var hasBackground: Bool?
        public var hasBorder: Bool?
        public var horizontalAlign: Datadog.ImageWidgetDefinition.HorizontalAlign?
        public var margin: Datadog.ImageWidgetDefinition.Margin?
        public var sizing: Datadog.ImageWidgetDefinition.Sizing?
        public var urlDarkTheme: String?
        public var verticalAlign: Datadog.ImageWidgetDefinition.VerticalAlign?

        public init(
            url: String,
            hasBackground: Bool? = nil,
            hasBorder: Bool? = nil,
            horizontalAlign: Datadog.ImageWidgetDefinition.HorizontalAlign? = nil,
            margin: Datadog.ImageWidgetDefinition.Margin? = nil,
            sizing: Datadog.ImageWidgetDefinition.Sizing? = nil,
            urlDarkTheme: String? = nil,
            verticalAlign: Datadog.ImageWidgetDefinition.VerticalAlign? = nil
        ) {
            self.url = url
            self.hasBackground = hasBackground
            self.hasBorder = hasBorder
            self.horizontalAlign = horizontalAlign
            self.margin = margin
            self.sizing = sizing
            self.urlDarkTheme = urlDarkTheme
            self.verticalAlign = verticalAlign
            self.type = .image
        }

        private init(
            type: Datadog.ImageWidgetDefinition.TypeValue,
            url: String,
            hasBackground: Bool?,
            hasBorder: Bool?,
            horizontalAlign: Datadog.ImageWidgetDefinition.HorizontalAlign?,
            margin: Datadog.ImageWidgetDefinition.Margin?,
            sizing: Datadog.ImageWidgetDefinition.Sizing?,
            urlDarkTheme: String?,
            verticalAlign: Datadog.ImageWidgetDefinition.VerticalAlign?
        ) {
            self.type = type
            self.url = url
            self.hasBackground = hasBackground
            self.hasBorder = hasBorder
            self.horizontalAlign = horizontalAlign
            self.margin = margin
            self.sizing = sizing
            self.urlDarkTheme = urlDarkTheme
            self.verticalAlign = verticalAlign
        }
    }
}

extension Datadog.ImageWidgetDefinition.HorizontalAlign {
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

extension Datadog.ImageWidgetDefinition.Margin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sm": .sm
            case "md": .md
            case "lg": .lg
            case "small": .small
            case "large": .large
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sm: "sm"
        case .md: "md"
        case .lg: "lg"
        case .small: "small"
        case .large: "large"
        case .other(let value): value
        }
    }
}

extension Datadog.ImageWidgetDefinition.Sizing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fill": .fill
            case "contain": .contain
            case "cover": .cover
            case "none": .none
            case "scale-down": .scaleDown
            case "zoom": .zoom
            case "fit": .fit
            case "center": .center
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fill: "fill"
        case .contain: "contain"
        case .cover: "cover"
        case .none: "none"
        case .scaleDown: "scale-down"
        case .zoom: "zoom"
        case .fit: "fit"
        case .center: "center"
        case .other(let value): value
        }
    }
}

extension Datadog.ImageWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ImageWidgetDefinition.VerticalAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "center": .center
            case "top": .top
            case "bottom": .bottom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .center: "center"
        case .top: "top"
        case .bottom: "bottom"
        case .other(let value): value
        }
    }
}

extension Datadog.ImageWidgetDefinition {
    public enum HorizontalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.ImageWidgetDefinition {
    public enum Margin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sm
        case md
        case lg
        case small
        case large
        case other(String)
    }
}

extension Datadog.ImageWidgetDefinition {
    public enum Sizing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fill
        case contain
        case cover
        case none
        case scaleDown
        case zoom
        case fit
        case center
        case other(String)
    }
}

extension Datadog.ImageWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}

extension Datadog.ImageWidgetDefinition {
    public enum VerticalAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case top
        case bottom
        case other(String)
    }
}
