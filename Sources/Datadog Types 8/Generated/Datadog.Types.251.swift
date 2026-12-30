public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesRequestStyle: Hashable, Sendable, JSON.Coded {
        public var hasValueLabels: Bool?
        public var lineType: Datadog.TimeseriesRequestStyle.LineType?
        public var lineWidth: Datadog.TimeseriesRequestStyle.LineWidth?
        public var orderBy: Datadog.TimeseriesRequestStyle.OrderBy?
        public var palette: String?

        public init(
            hasValueLabels: Bool? = nil,
            lineType: Datadog.TimeseriesRequestStyle.LineType? = nil,
            lineWidth: Datadog.TimeseriesRequestStyle.LineWidth? = nil,
            orderBy: Datadog.TimeseriesRequestStyle.OrderBy? = nil,
            palette: String? = nil
        ) {
            self.hasValueLabels = hasValueLabels
            self.lineType = lineType
            self.lineWidth = lineWidth
            self.orderBy = orderBy
            self.palette = palette
        }
    }
}

extension Datadog.TimeseriesRequestStyle.LineType {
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

extension Datadog.TimeseriesRequestStyle.LineWidth {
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

extension Datadog.TimeseriesRequestStyle.OrderBy {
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

extension Datadog.TimeseriesRequestStyle {
    public enum LineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dashed
        case dotted
        case solid
        case other(String)
    }
}

extension Datadog.TimeseriesRequestStyle {
    public enum LineWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case thick
        case thin
        case other(String)
    }
}

extension Datadog.TimeseriesRequestStyle {
    public enum OrderBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tags
        case values
        case other(String)
    }
}
