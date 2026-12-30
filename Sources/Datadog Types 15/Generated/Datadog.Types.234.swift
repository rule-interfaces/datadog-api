public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesBackground: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.TimeseriesBackground.TypeValue
        public var yaxis: Datadog.WidgetAxis?

        public init(type: Datadog.TimeseriesBackground.TypeValue, yaxis: Datadog.WidgetAxis? = nil) {
            self.type = type
            self.yaxis = yaxis
        }
    }
}

extension Datadog.TimeseriesBackground.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bars": .bars
            case "area": .area
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bars: "bars"
        case .area: "area"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesBackground {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bars
        case area
        case other(String)
    }
}
