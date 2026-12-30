public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridLabelColumn: Hashable, Sendable, JSON.Coded {
        public var textFormats: [Datadog.HeatgridTextFormatRule]?
        public var width: Datadog.HeatgridLabelColumn.Width?

        public init(textFormats: [Datadog.HeatgridTextFormatRule]? = nil, width: Datadog.HeatgridLabelColumn.Width? = nil) {
            self.textFormats = textFormats
            self.width = width
        }
    }
}

extension Datadog.HeatgridLabelColumn.Width {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "xs": .xs
            case "s": .s
            case "m": .m
            case "l": .l
            case "xl": .xl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .xs: "xs"
        case .s: "s"
        case .m: "m"
        case .l: "l"
        case .xl: "xl"
        case .other(let value): value
        }
    }
}

extension Datadog.HeatgridLabelColumn {
    public enum Width: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case xs
        case s
        case m
        case l
        case xl
        case other(String)
    }
}
