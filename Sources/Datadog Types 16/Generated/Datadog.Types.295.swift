public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BarChartWidgetStyle: Hashable, Sendable, JSON.Coded {
        public var display: Datadog.BarChartWidgetDisplay?
        public var palette: String?
        public var scaling: Datadog.BarChartWidgetStyle.Scaling?

        public init(display: Datadog.BarChartWidgetDisplay? = nil, palette: String? = nil, scaling: Datadog.BarChartWidgetStyle.Scaling? = nil) {
            self.display = display
            self.palette = palette
            self.scaling = scaling
        }
    }
}

extension Datadog.BarChartWidgetStyle.Scaling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "absolute": .absolute
            case "relative": .relative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .absolute: "absolute"
        case .relative: "relative"
        case .other(let value): value
        }
    }
}

extension Datadog.BarChartWidgetStyle {
    public enum Scaling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case absolute
        case relative
        case other(String)
    }
}
