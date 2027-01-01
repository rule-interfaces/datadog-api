public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointPlotWidgetLegend: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.PointPlotWidgetLegend.TypeValue

        public init(type: Datadog.PointPlotWidgetLegend.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.PointPlotWidgetLegend.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.PointPlotWidgetLegend {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case none
        case other(String)
    }
}
