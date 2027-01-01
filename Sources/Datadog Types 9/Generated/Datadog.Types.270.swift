public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetRequestStyle: Hashable, Sendable, JSON.Coded {
        public var lineType: Datadog.WidgetRequestStyle.LineType?
        public var lineWidth: Datadog.WidgetRequestStyle.LineWidth?
        public var orderBy: Datadog.WidgetRequestStyle.OrderBy?
        public var palette: String?

        public init(
            lineType: Datadog.WidgetRequestStyle.LineType? = nil,
            lineWidth: Datadog.WidgetRequestStyle.LineWidth? = nil,
            orderBy: Datadog.WidgetRequestStyle.OrderBy? = nil,
            palette: String? = nil
        ) {
            self.lineType = lineType
            self.lineWidth = lineWidth
            self.orderBy = orderBy
            self.palette = palette
        }
    }
}

extension Datadog.WidgetRequestStyle.LineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dashed": .dashed
            case "dotted": .dotted
            case "solid": .solid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dashed: "dashed"
        case .dotted: "dotted"
        case .solid: "solid"
        case .other(let value): value
        }
    }
}

extension Datadog.WidgetRequestStyle.LineWidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "thick": .thick
            case "thin": .thin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .thick: "thick"
        case .thin: "thin"
        case .other(let value): value
        }
    }
}

extension Datadog.WidgetRequestStyle.OrderBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tags": .tags
            case "values": .values
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tags: "tags"
        case .values: "values"
        case .other(let value): value
        }
    }
}

extension Datadog.WidgetRequestStyle {
    public enum LineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dashed
        case dotted
        case solid
        case other(String)
    }
}

extension Datadog.WidgetRequestStyle {
    public enum LineWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case thick
        case thin
        case other(String)
    }
}

extension Datadog.WidgetRequestStyle {
    public enum OrderBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tags
        case values
        case other(String)
    }
}
