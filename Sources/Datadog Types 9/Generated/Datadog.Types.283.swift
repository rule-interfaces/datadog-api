public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetFormulaCellDisplayModeOptions: Hashable, Sendable, JSON.Coded {
        public var trendType: Datadog.WidgetFormulaCellDisplayModeOptions.TrendType?
        public var yScale: Datadog.WidgetFormulaCellDisplayModeOptions.YScale?

        public init(trendType: Datadog.WidgetFormulaCellDisplayModeOptions.TrendType? = nil, yScale: Datadog.WidgetFormulaCellDisplayModeOptions.YScale? = nil) {
            self.trendType = trendType
            self.yScale = yScale
        }
    }
}

extension Datadog.WidgetFormulaCellDisplayModeOptions.TrendType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "area": .area
            case "line": .line
            case "bars": .bars
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .area: "area"
        case .line: "line"
        case .bars: "bars"
        case .other(let value): value
        }
    }
}

extension Datadog.WidgetFormulaCellDisplayModeOptions.YScale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "shared": .shared
            case "independent": .independent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shared: "shared"
        case .independent: "independent"
        case .other(let value): value
        }
    }
}

extension Datadog.WidgetFormulaCellDisplayModeOptions {
    public enum TrendType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case area
        case line
        case bars
        case other(String)
    }
}

extension Datadog.WidgetFormulaCellDisplayModeOptions {
    public enum YScale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shared
        case independent
        case other(String)
    }
}
