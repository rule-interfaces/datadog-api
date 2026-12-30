public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToplistWidgetStacked: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ToplistWidgetStacked.TypeValue
        public var legend: Datadog.ToplistWidgetStacked.Legend?

        public init(legend: Datadog.ToplistWidgetStacked.Legend? = nil) {
            self.legend = legend
            self.type = .stacked
        }

        private init(type: Datadog.ToplistWidgetStacked.TypeValue, legend: Datadog.ToplistWidgetStacked.Legend?) {
            self.type = type
            self.legend = legend
        }
    }
}

extension Datadog.ToplistWidgetStacked.Legend {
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

extension Datadog.ToplistWidgetStacked.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ToplistWidgetStacked {
    public enum Legend: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case inline
        case none
        case other(String)
    }
}

extension Datadog.ToplistWidgetStacked {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stacked
    }
}
