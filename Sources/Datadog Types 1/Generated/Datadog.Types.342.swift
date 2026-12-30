public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BarChartWidgetStacked: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.BarChartWidgetStacked.TypeValue
        public var legend: Datadog.BarChartWidgetStacked.Legend?

        public init(legend: Datadog.BarChartWidgetStacked.Legend? = nil) {
            self.legend = legend
            self.type = .stacked
        }

        private init(type: Datadog.BarChartWidgetStacked.TypeValue, legend: Datadog.BarChartWidgetStacked.Legend?) {
            self.type = type
            self.legend = legend
        }
    }
}

extension Datadog.BarChartWidgetStacked.Legend {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "inline": .inline
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .inline: "inline"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.BarChartWidgetStacked.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BarChartWidgetStacked {
    public enum Legend: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case inline
        case none
        case other(String)
    }
}

extension Datadog.BarChartWidgetStacked {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stacked
    }
}
