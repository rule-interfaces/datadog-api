public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SunburstWidgetLegendInlineAutomatic: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.SunburstWidgetLegendInlineAutomatic.TypeValue
        public var hidePercent: Bool?
        public var hideValue: Bool?

        public init(type: Datadog.SunburstWidgetLegendInlineAutomatic.TypeValue, hidePercent: Bool? = nil, hideValue: Bool? = nil) {
            self.type = type
            self.hidePercent = hidePercent
            self.hideValue = hideValue
        }
    }
}

extension Datadog.SunburstWidgetLegendInlineAutomatic.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inline": .inline
            case "automatic": .automatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inline: "inline"
        case .automatic: "automatic"
        case .other(let value): value
        }
    }
}

extension Datadog.SunburstWidgetLegendInlineAutomatic {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inline
        case automatic
        case other(String)
    }
}
